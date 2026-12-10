Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E37F606A330
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 21:20:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=dujemihanovic.xyz header.i=@dujemihanovic.xyz header.a=rsa-sha256 header.s=default header.b=o3yY8CEB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79FA110E60A;
	Thu, 10 Dec 2026 21:19:58 +0000 (UTC)
X-Greylist: delayed 316 seconds by postgrey-1.36 at gabe;
 Thu, 10 Dec 2026 21:19:52 UTC
Received: from vinatta.cz (vinatta.cz [37.205.8.231])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3252910E2EE
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 21:19:52 +0000 (UTC)
DKIM-Signature: a=rsa-sha256; bh=xuUhw/oegsNWUlM2Dut8hiyNqdgQ17KolgJnDs89TV4=; 
 c=relaxed/relaxed; d=dujemihanovic.xyz;
 h=Subject:Subject:To:To:Cc:Cc:From:From:Date:Date:MIME-Version:MIME-Version:Content-Type:Content-Type:Content-Transfer-Encoding:Content-Transfer-Encoding:Reply-To:In-Reply-To:In-Reply-To:Message-Id:Message-Id:References:References:Autocrypt:Openpgp;
 i=@dujemihanovic.xyz; s=default; t=1796937259; v=1; x=1797369259;
 b=o3yY8CEBfJyLtlyLlARyoBla+8Kw3Fn3gaqh5M5KIi1C4reePAD+OWEUSg/ulkBN0bzmbVc9
 Q8YXrKNjZc1i5UabxpwKNoBUxUcL5a32l5NwLQg2YEHVw1rEC79O/h/mgomKxvcaoPHsKqsaNzN
 JQAnQccXugCA4xyXCJGgmx6tH18GHAMiFsfo2vIJcDCmaM9Yfb3qa/xU8EFCIZEK1GrJ5hujbgj
 WshZW7cGf3opXXmzlxxznecKI1DAXIIDa8rZ98LzkYg/hEuDP7J3x2yWcJvQZktpKQjgm8YeU3a
 Xl/uPYwwpRIPwXD9hdgTwvAfjwxHQ7hhPsC+9UucEzz3A==
Received: by vinatta.cz (envelope-sender <duje@dujemihanovic.xyz>) with
 ESMTPS id f84db745; Thu, 10 Dec 2026 22:14:19 +0100
Message-ID: <a46bae3f-4b03-4940-9e4b-e637804c399c@dujemihanovic.xyz>
Date: Thu, 10 Dec 2026 22:13:57 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] backlight: ktd2801: Initialize properties before
 device registration
To: Thorsten Blum <blum@kernel.org>, Lee Jones <lee@kernel.org>,
 Daniel Thompson <danielt@kernel.org>, Jingoo Han <jingoohan1@gmail.com>,
 Helge Deller <deller@gmx.de>, Linus Walleij <linusw@kernel.org>,
 Jin Park <jinyoungp@nvidia.com>, Samuel Ortiz <sameo@linux.intel.com>
Cc: dri-devel@lists.freedesktop.org, linux-fbdev@vger.kernel.org,
 Karel Balej <balejk@matfyz.cz>
References: <20261119230733.790573-4-blum@kernel.org>
 <20261119230733.790573-5-blum@kernel.org>
Content-Language: en-US
From: =?UTF-8?Q?Duje_Mihanovi=C4=87?= <duje@dujemihanovic.xyz>
In-Reply-To: <20261119230733.790573-5-blum@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-BeenThere: dri-devel@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Direct Rendering Infrastructure - Development
 <dri-devel.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/dri-devel>
List-Post: <mailto:dri-devel@lists.freedesktop.org>
List-Help: <mailto:dri-devel-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/dri-devel>,
 <mailto:dri-devel-request@lists.freedesktop.org?subject=subscribe>
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,BULK_RE_SUSP_NTLD,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FROM_SUSPICIOUS_NTLD,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,T_PDS_OTHER_BAD_TLD,USER_AGENT_SANE_1
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 11/20/2026 12:07 AM, Thorsten Blum wrote:
> The backlight API requires max_brightness to be supplied at device
> registration and not to be modified afterwards. KTD2801 currently sets
> it after registering the device, allowing userspace to read a maximum
> brightness of 0 before the configured value is applied.
> 
> Pass the initial brightness and the maximum brightness to
> devm_backlight_device_register() to set them before the sysfs attributes
> become visible to userspace.
> 
> Fixes: a5554f1b5bc3 ("backlight: Add Kinetic KTD2801 Backlight support")
> Signed-off-by: Thorsten Blum <blum@kernel.org>

Acked-by: Duje Mihanović <duje@dujemihanovic.xyz>

Regards,
--
Duje
