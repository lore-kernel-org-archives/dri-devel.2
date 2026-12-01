Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54EAB606A6A9
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 10:28:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LV5oFAtu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0D8910F774;
	Tue,  1 Dec 2026 10:28:13 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 605B310F785
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 10:28:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 5DD1F61753;
 Tue,  1 Dec 2026 10:28:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796120886;
 b=CONQKIzkJS1g4Ds4U8im+ndVk6eAioyVDpQyPdpjPVh8u79M+aLF7z/aZrbVoAvn0nBa
 HhHh9kLMJiNMl7a2x3ZYy1jIWGwSyb76ePIGyHVQuY+vHk/BpQqiwQMVSTgjWjmMtChcz
 babq37YYeDN6LeP+drIGHxH4k76GWeHOMkOvPYlrxCoQkpywKRlFAKAD/iqa+yNcmEfsz
 gWhEgWXzg7/HuLaDkjaOg1uhPPCJHnd8Ti6JMzP4Q0FAgmIwPPT+JCMmss3Y8JBnvNOVj
 TwRjPoCNtHAYOYlIEliy6iNidIVJTbPXS2/hxC/o23M55hG9ROKCpAspzUd177UH6fw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796120886;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=4Tr3h7acRr2x9cjg9DCtV8Ui5BdhUhKK2M3FSJaMz88=;
 b=QCwbgre3w5I6zOsmCBiBQP+gU1WqgOM90fpsD+DROHE1BEfpqgAVFsIP/PJHu5VV06Im
 0LKVtcA/u/c0rAUgzwVZ2Yu5n4SQtGi1j29uZTe7szD6XxP/nypZVh1Wy9z0rj5QW6KKl
 swFs6amXgESPaMpgvJ/JrFMeJtSdJj/pEawzxr4kr4LjXGv29CS9Mc4zUhXoo4t8cwjLq
 jw/+5606GOP6YBciou+SqTNH/J+W8a+scNqJAuL7t2GUe5SYQZnTyPV2TZ09inqNo9xZL
 3/MO1okHBCbEsrFQMnOZnhlVRJ/55qLHitMAz+sV3WbrbdYeFijXql/ESGQ2Dd4H+og==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 8A5071F00893;
 Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796120886;
 bh=4Tr3h7acRr2x9cjg9DCtV8Ui5BdhUhKK2M3FSJaMz88=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=LV5oFAtuX72Cqu+nOS+nKPVcjB2r2lxC1PDtxagQvBPGybzfkuf0lKwH5Tjf9eOUK
 Jk1Z//u1ID7gy97ruHuoXGczOAeXYvHVaVe3k9nGbaI+DynPo9HbUc6BfhrYdqPBMD
 KH4kE6s+P3zpS5Zs32dLNP45RVqC/faYg4csMd9tHIj0UTtXK2a59dDGLKEGEZi7Pu
 zmkbZdBUdNY5EdR604KeKZz8noAP3X9Y9mgOqNATHvuOsotQeJvpzygx4op0knPv9/
 mcruNu8oDDllPI9Sk+lLbZlvDmtI+Q1djSSxoAjWKzz9J2IHziCdPTAp4T7pUM/8Cp
 ZbDHGsZLYOcCg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 05DDC4ED02;
 Tue,  1 Dec 2026 10:28:05 +0000 (UTC)
From: Arun Iyengar via B4 Relay <devnull+aiyengar1990.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] drm/rockchip: vop2: Give each RK3588 video port its
 own cluster
Date: Tue, 01 Dec 2026 10:28:04 +0000
Message-Id: <20261201-vop2-axi-primary-v2-0-e111a8c05883@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NQQ6CMBBFr0Jm7ZhOIwKuvIdhUcoAY8SSFhsI4
 e4C7l2+5P33FwjshQPckgU8Rwni3hvoUwK2M++WUeqNQSt9JdKE0Q0azSQ4eOmNn7HIqLGVUXW
 RM2yzwXMj05F8lD8On+rJdtw7u9FJGJ2fj89Iu/cnHwkJ8zq12aVQqVbZve2NvM7W9VCu6/oFO
 5Gpq8IAAAA=
X-Change-ID: 20261121-vop2-axi-primary-971fcba0d98e
To: Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Sascha Hauer <s.hauer@pengutronix.de>, Rob Herring <robh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, 
 Cristian Ciocaltea <cristian.ciocaltea@collabora.com>, 
 Arun Iyengar <aiyengar1990@gmail.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796120884; l=1623;
 i=aiyengar1990@gmail.com; s=20261110; h=from:subject:message-id;
 bh=MRBTdN0WjXpbOMo0GXfYRsOq6pStJWYJ9K8YI0tcp7g=;
 b=BhJNCzUOVc1E/N2I3MsdNUYQOuQmolgI6az3vuthx+YCSgmLCBpzduxFWDzU/4l0I7ZYt6Z7a
 fbNZbNSlUt6DfKXXPa38Sm2OYplqe1/vzejKO3O+mwiOt4ltSEfer/2
X-Developer-Key: i=aiyengar1990@gmail.com; a=ed25519;
 pk=zXpRgUTrhaFe6jLyPqbBy3ccfkj04w0g2690Wv3mg+0=
X-Endpoint-Received: by B4 Relay for aiyengar1990@gmail.com/20261110 with
 auth_id=1480
X-Original-From: Arun Iyengar <aiyengar1990@gmail.com>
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
Reply-To: aiyengar1990@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FREEMAIL_REPLYTO_END_DIGIT,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tested on Orange Pi 5, HDMI 4K120 + DP 4K60, v7.3 plus local HDMI FRL and
750 MHz aclk_vop (not in mainline): 7207 bad frames in 60 s before, 0 after.
With KASAN, an injected vop2_create_crtcs() failure binds on retry without
a splat (the use-after-free itself was not reproduced), and with VP0 + VP2
Cluster1 defaults above VP2's primary.

This does not enforce the TRM rule Chaoyi Chen quoted (one video port's
layers on one AXI port); overlay planes are unchanged.
Applies with Chaoyi Chen's 8K series [1]: VP0 keeps Cluster0 and Cluster1.

[1] https://lore.kernel.org/all/20261116084555.1061-4-kernel@airkyi.com/

Developed with Claude (Anthropic), which wrote the code and the commit
messages. I reviewed every change.

---
Changes in v2:
- New patch 1: clean up after a failed vop2_create_crtcs() (Sashiko).
- Patch 2: primary planes get the lowest default zpos (Sashiko).
- Patch 2: commit message states overlays and VP0+VP1 boards are
  unchanged (Sashiko).
- Patch 2: drop the Fixes tag; mainline cannot reach this load.
- Link to v1: https://patch.msgid.link/20261121-vop2-axi-primary-v1-1-8d5c74905207@gmail.com

---
Arun Iyengar (2):
      drm/rockchip: vop2: Clean up after a failed vop2_create_crtcs()
      drm/rockchip: vop2: Give each RK3588 video port its own cluster

 drivers/gpu/drm/rockchip/rockchip_drm_vop2.c | 43 +++++++++++++++++++---------
 1 file changed, 30 insertions(+), 13 deletions(-)
---
base-commit: c408466a4dfaee4b12587e926c5b85e68c8b3c40
change-id: 20261121-vop2-axi-primary-971fcba0d98e

Best regards,
--  
Arun Iyengar <aiyengar1990@gmail.com>


