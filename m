Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 843A9606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 22:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=Rr2sZjBn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E02E810E571;
	Mon, 14 Dec 2026 22:35:06 +0000 (UTC)
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9F37010E5D1
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 22:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com; 
 s=20170329;
 h=Content-Transfer-Encoding:Content-Type:MIME-Version:Message-ID:
 Date:Subject:Cc:To:From:From:Reply-To;
 bh=IkLfL2ASezXPGqVt96K+rKzygrTyq/y5Bn/y49Dh3Kk=; t=1797287700; x=2112647700; 
 b=Rr2sZjBntT1uUqn8ygJrcC2DH3pJ57TyIaP5zN5hIfI+nPl/VwUS2N+zWJgbK7FXpCpDllwLguh
 wd+vq9ShO1fx4IfP8hnscNSqlIk4Ui1PST2M4mdTq+N8CFGaajn7GtwRKys75kmtoKMIFHGOfTf2+
 WDupIu1YHpbkuIGsX0XhBuFAKdppk6Hf756XuFQq366ceFbpwwtt6Jqf0IAxaWVXruzEf6rUKGST3
 zC4lGcAKSX7J6GsxorIZk0rTQ65nJrfQvWA72yjMN1+7llDRbNRzTkn5u/MEmlAEExh7ipHMPSwl0
 wMERKSQf/zQ6iU3uw2BWdhgUWXLHyuNIlAVA==;
Received: from [179.105.94.163] (helo=prince)
 by fanzine2.igalia.com with esmtpsa 
 (Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_256_GCM:256) (Exim)
 (envelope-from <mcanal@igalia.com>) id 1xdEdB-000000065vR-3uLB;
 Mon, 14 Dec 2026 23:34:54 +0100
From: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Dave Stevenson <dave.stevenson@raspberrypi.com>,
 Raspberry Pi Kernel Maintenance <kernel-list@raspberrypi.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Frank.Li@oss.nxp.com
Cc: =?UTF-8?q?Ma=C3=ADra=20Canal?= <mcanal@igalia.com>, vkoul@kernel.org,
 imx@lists.linux.dev, Frank Li <Frank.Li@nxp.com>
Subject: Re: [PATCH 1/1] drm: use dmaengine API instead of raw function
 pointers
Date: Mon, 14 Dec 2026 19:32:37 -0300
Message-ID: <179728755179.1164624.2740498315325760488.b4-ty@igalia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
References: <20261002200620.230735-1-Frank.Li@oss.nxp.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Fri, 02 Oct 2026 16:06:19 -0400, Frank.Li@oss.nxp.com wrote:
> Replace direct calls through dma_async_tx_descriptor and
> dma_device function pointers with the proper dmaengine API
> wrappers in vc4_dsi and omap_dmm_tiler.
> 
> 

Applied to drm-misc-next, thanks!

[1/1] drm: use dmaengine API instead of raw function pointers
      commit: 6f4d00fc3aba7be2f4dbb8fdbb03b8791844b66b

Best regards,
- Maíra
