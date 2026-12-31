Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4BBB606A31F
	for <dri-devel@archiver.kernel.org>; Thu, 31 Dec 2026 21:07:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nabladev.com header.i=@nabladev.com header.a=rsa-sha256 header.s=dkim header.b=RXTPxAJS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C104D10E219;
	Thu, 31 Dec 2026 21:07:47 +0000 (UTC)
Received: from mx.nabladev.com (mx.nabladev.com [178.251.229.89])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 70FF110E219;
 Thu, 31 Dec 2026 21:07:41 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 03A0710F02F; Thu, 31 Dec 2026 22:07:31 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=nabladev.com;
 s=dkim; t=1798751255;
 h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=Asq2dnjhNqx+D9kxbOtAPH6S9UOaiYzBsDRvVTn6GVM=;
 b=RXTPxAJSChhYw/asdDFMsiuHp1p2YD1ty/Cpw8/J9TMpN11ZqhYuWJpVXqCKaffHVR6bKY
 hf5hxrK4gZoDYuFAL/KsuHg+Omfg+tNBLthdpbW6SpE3UlFK9BkwpY1zv5+Aq7QyNsToEA
 ZKuapCUdh6+XMZ98ycFw9Tsxng6cTWusIvSjU8mwaZGtrQJytjWqD8DbcyrGpFOSXG6Okx
 Fs7s/VK0CRjzeCKKkgSBXBVBle+qP0xdjT9O7g8FAM49UyBwrM5Yi/o5leIYVJ9+EJxUGc
 ZCKczXQHRNgnTviIyCNS7AIVrdlDV+QUsAupS0AxLn3GDifKyTUtkuQ/GJjKwg==
Message-ID: <37aa910c-ca96-4a5e-bced-7c567562ab84@nabladev.com>
Date: Thu, 31 Dec 2026 22:07:31 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
To: Danilo Krummrich <dakr@kernel.org>
Cc: dri-devel@lists.freedesktop.org, David Airlie <airlied@gmail.com>,
 Li Chen <me@linux.beauty>, Lyude Paul <lyude@redhat.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Ole Carlsen <ole.carlsen@tutamail.com>,
 Simona Vetter <simona@ffwll.ch>, Thomas Zimmermann <tzimmermann@suse.de>,
 =?UTF-8?Q?Uwe_Kleine-K=C3=B6nig?= <ukleinek@debian.org>,
 linux-kernel@vger.kernel.org, nouveau@lists.freedesktop.org
References: <20261025213027.842978-1-marex@nabladev.com>
 <20261231204828.2678085-1-dakr@kernel.org>
Content-Language: en-US
From: Marek Vasut <marex@nabladev.com>
In-Reply-To: <20261231204828.2678085-1-dakr@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3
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
X-Spam-Status: No, score=-7.4 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/31/26 9:48 PM, Danilo Krummrich wrote:
> On Sun, 25 Oct 2026 22:30:06 +0100, Marek Vasut wrote:
>> [PATCH] Revert "nouveau: pci: quiesce GPU on shutdown"
> 
> Applied, thanks!
> 
>    Branch: drm-misc-fixes
>    Tree:   https://gitlab.freedesktop.org/drm/misc/kernel.git
> 
> [1/1] Revert "nouveau: pci: quiesce GPU on shutdown"
>        commit: 4d4037e1b5ea
> 
> The patch will appear in the next linux-next integration (typically within 24
> hours on weekdays).
> 
> The patch is queued up for Linus's tree and should land in the next -rc release.

Thank you very much !
