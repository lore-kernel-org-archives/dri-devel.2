Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67A9C606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 10:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=1IqfGJoF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3AC610FD31;
	Tue, 15 Dec 2026 10:01:25 +0000 (UTC)
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E197E10FD16
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 10:01:18 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-04.galae.net (Postfix) with ESMTPS id 1E332C08CA6;
 Tue, 15 Dec 2026 10:01:34 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 75D8B60080;
 Tue, 15 Dec 2026 10:01:17 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id C42D4103C1CAE; Tue, 15 Dec 2026 11:01:12 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1797328876; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=ZbkPwqSP+fB84pyCYpJhHFcu5ut2v1vswMOmhvmDFIE=;
 b=1IqfGJoFtdKaUslQeJ83b6+gRbee7RNDVuytLdcNNNgoVU6zcrbdttmbSqPSZh8bg7mZMj
 txiQptW75U6/+keMj5URM6i4TfzhAv+vokvF7n3275iLillfiL7ugopwqPx/a+KDhkhql2
 MsumxpH5ImzpRvyXFOToFxsWvthC1pweDVsEU+qXLPHgZIbufW4AwmdfWvWHiX4amukBUR
 WIUWR5G3L0TqbmP8R/aGoO9nF5R7Zf0FKOFwArp36hwxrhKx2K0NzlRLZp4+d/o31FTPoE
 GwqdJrC91PpnRLN/EQTNarnoSYR8pTmcdzb77fr9aWMWSEWFXqwl7XRHhBYFtA==
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH] drm: of: Fix drm_of_get_data_lanes_count_remote()
 return value documentation
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Kory Maincent <kory.maincent@bootlin.com>
Cc: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>, 
 Javier Martinez Canillas <javierm@redhat.com>, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 thomas.petazzoni@bootlin.com, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
In-Reply-To: <20261208150657.357452-1-kory.maincent@bootlin.com>
References: <20261208150657.357452-1-kory.maincent@bootlin.com>
Date: Tue, 15 Dec 2026 11:01:10 +0100
Message-Id: <179732887007.310364.15543941734105501787.b4-review@b4>
X-Mailer: b4 0.16.0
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, 08 Dec 2026 16:06:56 +0100, Kory Maincent <kory.maincent@bootlin.com> wrote:
> Update drm_of_get_data_lanes_count_remote() return value documentation
> to match the drm_of_get_data_lanes_count() return value documentation.
> The drm_of_get_data_lanes_count_remote() is only a wrapper around the
> drm_of_get_data_lanes_count() and therefore returns the same error
> codes.
> 
> 
> [...]

Reviewed-by: Luca Ceresoli <luca.ceresoli@bootlin.com>

-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com

