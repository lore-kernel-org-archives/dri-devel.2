Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAE9A606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:29:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=ZHcGATCC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4FF6E10E969;
	Tue,  1 Dec 2026 09:29:24 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA8F710E969
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:29:17 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 338E5C2B9CB;
 Tue,  1 Dec 2026 09:29:26 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B4599603CB;
 Tue,  1 Dec 2026 09:29:15 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 10A8711EA0BA5; Tue, 01 Dec 2026 10:29:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796117350; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=HkB7pId98mwaJ2mE6r1c2Nvr/6xFnJMxiP/dkkNQDNc=;
 b=ZHcGATCCIRJ6a/DWbPo1Wq7ZXJa2RQbkHWSn29HFwY0UQPBLkUkIiBQI6NJNtqMNxRpzQ2
 rfb9eAKUw0bUo4vjsZsAOL0IKSeG2iOavNFbT4oNfIDFjwNh7Tgchs9xoDZfM9lar5Su2h
 v8U+2J8iZD7Gx8tMW+BN5OdP7PZBwa6G/iWrYBI7az8WBPaTowSyUJW2vpfn2msoiGc5dy
 EPaKP6SpkWxq33RwYhZth5crzEak1l8jav51C4dI+v4rMxZfRKnsQhm9wP8v27m2uxffY6
 b8sV2rNrhClHZzxObhSpUXAJjmVEywlF5ZbFDW5XiKW6GJgXM16Iyh/GyJ2Jtg==
Message-ID: <5f25071e-8c8d-4b05-8359-fd63757a3c1e@bootlin.com>
Date: Tue, 1 Dec 2026 10:29:04 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Betterbird (Linux)
Subject: Re: [PATCH] drm/tilcdc: Fix the driver data used in suspend and resume
To: =?UTF-8?Q?M=C3=A0xim_Pedraza_Padilla?= <maximpedraza@gmail.com>,
 Jyri Sarha <jyri.sarha@iki.fi>,
 Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
References: <20261201091036.230021-1-maximpedraza@gmail.com>
From: Kory Maincent <kory.maincent@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261201091036.230021-1-maximpedraza@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/1/26 10:10, Màxim Pedraza Padilla wrote:
> The probe stores the driver private structure as driver data, but the
> suspend and resume callbacks read it back as a struct drm_device. Since
> the DRM device is embedded in the private structure, but not at its
> start, they pass a wrong pointer to drm_mode_config_helper_suspend() and
> drm_mode_config_helper_resume(), and suspend oopses:
> 
>    Unable to handle kernel paging request at virtual address 3bd8be0c
> 
> Get the private structure and use the DRM device embedded in it.

This has already been fixed.
https://lore.kernel.org/lkml/20261103-v7-4-topic-am335lpm-tilcdc-v1-1-b7f91f9c9a05@baylibre.com/

-- 
Köry Maincent, Bootlin
Embedded Linux and kernel engineering
https://bootlin.com

