Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 13750606A333
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:39:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yZSrv55x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 73F5010E362;
	Mon, 21 Dec 2026 05:39:21 +0000 (UTC)
Received: from mail-oi2-f3.google.com (mail-oi2-f3.google.com [74.125.231.195])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F43310E55B
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:39:15 +0000 (UTC)
Received: by mail-oi2-f3.google.com with SMTP id
 5614622812f47-4af85d1cb34so539120b6e.0
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:39:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797831554; x=1798436354; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
 b=yZSrv55xcaBEUuSy0BqKHmNFVTDkNaouuAU30qV/cSCwfR5kDcozq8RGKw9sJXXEE5
 N14RK9yEnoAA/6rCgkQWvGhIlG9tnldFVwuJ+77jU0VZ27iNKADtGCfTdKq6OlC5Zb88
 voJOTP+90z5C3HbDRozCRRFVdQRngyOU8WTJZO02i5nBU15b+8Voc7kzOFsya3TgrIr/
 ejApSzKllYVrP5m4X3GEoMujSe+q+C1ZYyjSOXbhQlofUWXJ2Rh3puM7jialFfFZHSBB
 f358/otS9Nz4zTgVhN7h98fKevWNbbXTFX425EnTKjOlvuPv3G1o6u946xiZwCWNuY6N
 +kYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797831554; x=1798436354;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=DF9+zCpnBEw3nvQvBnIuZkLfuK0XovKT18DKYMBlcmo=;
 b=KDTDyS6kwOv/EuW89vLjaaFhVLLj5BywwD1A3/rbnIC1ao8q0sn59XkmB0R4cNckzK
 eys9MHRQ2lNKiX9n6TjzyyPyecsw+yHKkptyGBvwdmL5Trjknv8QQ9rveEikumGmLAlt
 w70pOKJPXiwMc4KatNpIp74J9JiU9aCkzbu3VdZlhotOOj/1pFvqavmhT0K6OD9BEM7f
 t7SmQgFZj3DQK4U8PrZlscTM0vXvIwr/lBzucThXYzDHfWKjKvoAEiUM+lcTbYyRZRX0
 FLxOEpNajPbHms7CVbW82rdNcgqfwwx/+Ou1DdUMoFNLV7KcFJV/LNNs+GCVJAtNKRev
 dxtg==
X-Forwarded-Encrypted: i=1;
 AL+hErE9Eqrx6KDr2gOe5iJBIzxGSBURmo12wFf10ub3c2v3jzg0e9ZG75gXq4VQgtddVUX6+41tTd5rzNo=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHU4bgmAe6m02tGuBYGHrzGCmguLxHharHxULUJvM2OqGkTToVK
 CpME1cpX9Soybp9Ezb2qk12mBoV5DhDfXoInlUyQzJgFtL071AAA1KCA
X-Gm-Gg: AZFdTZeEB3tptKjZg+aU+G4WqBF+WeCAO4dqbMJiePyntGmtPuuZXjS3TenPq+tPPUg
 aFooLnAv7fIvRhfj82g7qAmWjR+54992zFRPdN86KXtAtTG+cfMKR9mTok3E8UuC7CQrSNJ+l+T
 +ihkOJjXV2XoVqCdd3zjazgtCTtJsSfVDrHPrlWFZQnw5mHbJ5CKU4V/PNmKeF4jrryBuY9xD2q
 KuikueOVsUaixbhnZTuH+fJdRF4abJXco2SA16jRFrhGP6JXyrONg689Nz1IyUpcaRe/qRJLHx5
 BJYdRxDpI9Tgmt7g12psvazeSAl4+tnz/KrDVvxbPqB6v8d8qqVekHjtn/P5r4DITCNUmqypNz7
 S3hcTCasjkjR2NJIYmSyLnJ/kEmFV1AXcqDptyt+8tqWlMC7ihrSVXlF/5SnSVdmbdqiL+I+5/X
 boz7nVwnnyznbE+73mPivwQaRo8YPdz0td+HxWRM/bsh5flAsHmtPocECSOyRsUb0gwWUqCe55c
 GMTQo9X6yA7gxsSOzPMVTTxivBQF3/mLw9k22UxwkNowSVg/wLJlkwXIsT+j3tIv8aibqKu2Hct
 itba0ezT6JjCVUa8XLl9/R4omNtm09EL87AFqBIyS8ma8FZdWt++xEgtyB7BBAAu0J7JQvj987M
 F790=
X-Received: by 2002:a05:6820:81ce:b0:715:21d1:b87 with SMTP id
 006d021491bc7-72eb458058dmr3480930eaf.0.1797831554445; 
 Sun, 20 Dec 2026 21:39:14 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
 by smtp.gmail.com with ESMTPSA id
 006d021491bc7-732d3ee8ac4sm2263833eaf.8.2026.12.20.21.39.11
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 20 Dec 2026 21:39:13 -0800 (PST)
Message-ID: <6e4fede9-c1a3-4159-83e7-9af130457e29@gmail.com>
Date: Sun, 20 Dec 2026 23:39:10 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] PCI/PME: Clear stale Root Port PME on runtime resume
To: Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
 Bjorn Helgaas <bhelgaas@google.com>, "Rafael J. Wysocki"
 <rafael@kernel.org>, Priyank Rathod <rathodpriyank@google.com>
Cc: Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>,
 Lyude Paul <lyude.paul@maintainer.cc>,
 "Derek J. Clark" <derekjohn.clark@gmail.com>,
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>,
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org,
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 nouveau@lists.freedesktop.org, stable@vger.kernel.org
References: <20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com>
 <c5817930-2cad-450a-a7dc-48889b9f5eb9@gmail.com>
 <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Language: en-US
From: Ryan Brue <ryanbrue.dev@gmail.com>
In-Reply-To: <35fcb7ae-a480-4f6e-af10-d6a0838f9df4@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-4.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=no autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Krishna,

On 12/20/26 9:29 PM, Krishna Chaitanya Chundru wrote:
> what is stopping us to clear root status with the help of quirk


Nothing -- that's what the quirk does. It clears Root Status from a 
DECLARE_PCI_FIXUP_RESUME for [1022:14ed]. pme_poll only came up because 
it was asked whether pme_poll would already clear it, and it doesn't. 
Since this only happens on this Root Port, I can send v3 as the quirk. 
Thanks for bearing with me :)

Best Regards,
Ryan Brue

