Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B8BE606A32D
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 14:06:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=C92tQ95j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF38210EBE3;
	Wed,  9 Dec 2026 14:06:32 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8221C10EBE3
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 14:06:26 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id D9026C08C9F;
 Wed,  9 Dec 2026 14:06:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id B8229601DE;
 Wed,  9 Dec 2026 14:06:24 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 4003911ED0168; Wed, 09 Dec 2026 15:06:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796825179; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:content-language:in-reply-to:references;
 bh=bPRssOmAahdaMH72qPEc3HJaowGrjz0vo9/67e3l0T8=;
 b=C92tQ95jhvciNyCP9Sfze3BJlvEU69/YOVEmYGlGuQPu63Nd7MyGf21C7aGIjUdaH8TQiY
 kwbF0RePq+3Rc4Za5T5RKOH+g94L0Z2i8SUAE80nkh+S4qam5d4gy8m3njTMfH7lEpoucH
 8hh5YdHnh7sW2QpGiJRgiI/ef+WPQcignLoNHu0+jf8dOlsu3pMxB/qXrfZRY2B5K3roCY
 +yEf5QnI+4RkEqaVVsRwJukBXYqQWtr8lu+T5zGn8qiUVZxINh4PDLbyJKJ9Y8UzxhaPcG
 mxcsWaqp6RNzn9fzzcQRJVIoA0qHTqJeEkDdhZn3NW5VEIFX9fGQhDP8RLpMpA==
Message-ID: <47278032-e4e1-49d0-b354-d6ce762aefe9@bootlin.com>
Date: Wed, 9 Dec 2026 15:06:12 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 1/4] drm/vkms: Fix inverse lut naming scheme in script
To: Robert Mader <robert.mader@collabora.com>, dri-devel@lists.freedesktop.org
Cc: Pekka Paalanen <pekka.paalanen@collabora.com>,
 Harry Wentland <harry.wentland@amd.com>, Melissa Wen <mwen@igalia.com>,
 Sebastian Wick <sebastian.wick@redhat.com>,
 Haneen Mohammed <hamohammed.sa@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Melissa Wen <melissa.srw@gmail.com>, Oarora Etimis <oaroraetimis@gmail.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>,
 David Airlie <airlied@gmail.com>,
 Leandro Ribeiro <leandro.ribeiro@collabora.com>, linux-kernel@vger.kernel.org
References: <20261204145427.221618-1-robert.mader@collabora.com>
 <20261204145427.221618-2-robert.mader@collabora.com>
From: Louis Chauvet <louis.chauvet@bootlin.com>
Content-Language: en-US
In-Reply-To: <20261204145427.221618-2-robert.mader@collabora.com>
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



Le 04/12/2026 à 15:53, Robert Mader a écrit :
> We went with in srgb_inv instead of inv_srgb in commit 3c7c3c12dfc7
> ("drm/vkms: replace uniform sRGB LUT and its inverse with optimal ones")
> thus adopt the script to reflect that.
> 
> Fixes: e64f6256cd12 ("drm/vkms: add script to create optimized LUTs for color curves")
> Signed-off-by: Robert Mader <robert.mader@collabora.com>

Reviewed-by: Louis Chauvet <louis.chauvet@bootlin.com>
