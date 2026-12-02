Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 362D3606A32E
	for <dri-devel@archiver.kernel.org>; Wed,  2 Dec 2026 09:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=eEoEDdfY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 995FE10FF91;
	Wed,  2 Dec 2026 09:23:03 +0000 (UTC)
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7DD7E10FFA2
 for <dri-devel@lists.freedesktop.org>; Wed,  2 Dec 2026 09:22:57 +0000 (UTC)
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
 by smtpout-03.galae.net (Postfix) with ESMTPS id 451B54E41801;
 Wed,  2 Dec 2026 09:22:56 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
 by smtpout-01.galae.net (Postfix) with ESMTPS id 0F50C6075F;
 Wed,  2 Dec 2026 09:22:56 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon)
 with ESMTPSA id 637E811EA147E; Wed, 02 Dec 2026 10:22:51 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
 t=1796203374; h=from:subject:date:message-id:to:cc:mime-version:content-type:
 content-transfer-encoding:in-reply-to:references;
 bh=HLf7RV7mDVc1JWBMfLsSI3UPudsIB5Lv0syztn5uNbs=;
 b=eEoEDdfYO3VfgGLFG7p/jT3pHrqtca5inUEi4HXU2fR4jB6J+hz7V2F7+IxXKCGbzb0q3X
 hREvb56EhQ7BpOmiy1/TECcpfS5HDKNeU4qsQaZTWWe0Zyx0M5FRfVd7VP3xK/143EZKu/
 Ix4g9jehOHNpz2rVIcrky4UyBJm93/UE8GQVhThMQtqSrUzIhc8P4+INaqaMW8/4PuZUVS
 SigX7miIw2f1yEsZDZ6QHefWYGBkGCe9256gGE5ncpu0SuiC2QToIsI6ucx0+tjeMuaMBM
 Y/dHMaWgALhfsi+8c4KwJYkumSpq51V/v7Mb/2l0UWpWxnX4HESL0QA0AhzMDA==
From: Luca Ceresoli <luca.ceresoli@bootlin.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>, 
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>, 
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sam Ravnborg <sam@ravnborg.org>, Dmitry Baryshkov <lumag@kernel.org>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
In-Reply-To: <20261125-b4-lt9611uxc-fw-verify-v1-0-7aed8dec8018@oss.qualcomm.com>
References: <20261125-b4-lt9611uxc-fw-verify-v1-0-7aed8dec8018@oss.qualcomm.com>
Subject: Re: [PATCH 0/2] drm/bridge: lt9611uxc: fix firmware update
 verification
Message-Id: <179620337126.894022.6149319486797127716.b4-ty@b4>
Date: Wed, 02 Dec 2026 10:22:51 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On Wed, 25 Nov 2026 01:13:14 +0200, Dmitry Baryshkov wrote:
> The firmware update verifies the flash backwards: it reports a failure
> when the read-back matches the image and success when it does not. The
> read-back itself is also broken, as it never switches the flash into
> read mode. Updating an SM8350-HDK bridge from firmware 0x41 to 0x43
> printed "updates successfully" even though the comparison had failed.
> 
> Fix both.
> 
> [...]

Applied, thanks!

[1/2] drm/bridge: lt9611uxc: read the flash back in read mode
      commit: 4b11f7eec892cbe1cf8cf45df3cfa6f16cd163e1
[2/2] drm/bridge: lt9611uxc: report a failed firmware update as a failure
      commit: c8b47ff592436c2dabd8001c6a5e653f80a40e64

Best regards,
-- 
Luca Ceresoli, Bootlin
Embedded Linux and Kernel engineering
https://bootlin.com


