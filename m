Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA53F606A333
	for <dri-devel@archiver.kernel.org>; Thu,  3 Dec 2026 15:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=bifNak2p
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 24C0F1129AC;
	Thu,  3 Dec 2026 15:25:55 +0000 (UTC)
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
 by gabe.freedesktop.org (Postfix) with ESMTP id 3E71F10E74D
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 15:25:49 +0000 (UTC)
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
 by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E8408152B
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 07:25:45 -0800 (PST)
Received: from [10.2.11.19] (usa-sjc-imap-foss1.foss.arm.com [10.121.207.14])
 by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id
 7F19A3F7D8
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 07:25:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
 t=1796311548; bh=6sVi0cX1IqXGB9W81RrtWiwXcyUydl03eZDKzvZ3u5k=;
 h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
 b=bifNak2pAECLYXZLC1IXUOOy6RG1F/zv50h2hTyeUgf5eOAEWfxchFWUeZO+SWMkO
 9V9Ehi1XwIY6g3qh7C4A8QyaEdBVi2VdZe02TiieY0OgdcoSJ0wpSGQl6dRBL1R8YB
 XulW2dKgcFaqReIpSmXTcW6mGnfLsZ4lyE4pbyNo=
Date: Thu, 3 Dec 2026 15:25:41 +0000
From: Liviu Dudau <liviu.dudau@arm.com>
To: Luo Liu <Luo.Liu@cixtech.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Russell King <linux@armlinux.org.uk>,
 dri-devel@lists.freedesktop.org, Ayan Halder <Ayan.Halder@arm.com>,
 Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Kory Maincent <kory.maincent@bootlin.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 linux-kernel@vger.kernel.org, cix-kernel-upstream@cixtech.com,
 Wuyi.Shen@cixtech.com
Subject: Re: [PATCH v7 0/4] drm/komeda: use the bridge connector
Message-ID: <axGJ9bWx6txABMbx@e142607>
References: <20261201092432.387696-1-Luo.Liu@cixtech.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201092432.387696-1-Luo.Liu@cixtech.com>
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
X-Spam-Status: No, score=-8.6 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 01, 2026 at 05:24:28PM +0800, Luo Liu wrote:
> Bridges following the new DRM bridge model no longer create a connector
> themselves: the display driver has to attach them with
> DRM_BRIDGE_ATTACH_NO_CONNECTOR and create one connector for the whole
> chain with drm_bridge_connector_init().
> 
> komeda_attach_bridge() is reached from the probe path, so the first patch
> reports its attach failures with dev_err_probe().
> 
> drm_bridge_connector_init() creates the connector with
> drmm_connector_init(), which does not allow a ->destroy hook, so the mode
> configuration has to be released by DRM as well. The second patch
> switches komeda to drmm_mode_config_init() and adapts the private object
> cleanup to the new teardown order, as a preparation for the connector
> switch.
> 
> The third patch converts komeda to the new model.
> 
> The fourth patch frees the interrupt before the mode configuration and
> drm->dev_private are torn down, so the shared interrupt handler cannot
> dereference a cleared dev_private.
> 
> Changes in v7:
> - Added a preparation patch that uses dev_err_probe() when attaching a
>   bridge, and used dev_err_probe() for the bridge connector init failure.
> 
> Luo Liu (4):
>   drm/komeda: Use dev_err_probe() when attaching a bridge
>   drm/komeda: Use drmm_mode_config_init()
>   drm/komeda: Use the bridge connector
>   drm/komeda: Free the IRQ before clearing dev_private
> 
>  drivers/gpu/drm/arm/display/Kconfig           |  2 +
>  .../gpu/drm/arm/display/komeda/komeda_crtc.c  | 17 ++++++--
>  .../gpu/drm/arm/display/komeda/komeda_kms.c   | 41 +++++++++++--------
>  .../gpu/drm/arm/display/komeda/komeda_kms.h   |  2 +-
>  .../arm/display/komeda/komeda_private_obj.c   | 23 ++++++++---
>  5 files changed, 59 insertions(+), 26 deletions(-)
> 
> -- 
> 2.25.1
> 

Pushed to drm-misc-next.

Best regards,
Liviu

-- 
====================
| I would like to |
| fix the world,  |
| but they're not |
| giving me the   |
 \ source code!  /
  ---------------
    ¯\_(ツ)_/¯
