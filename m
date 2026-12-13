Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0255E6070FD5
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OMtsTaeL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 62DC410E385;
	Sun, 13 Dec 2026 08:35:16 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EBA0610E385
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:35:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id D42A84511D;
 Sun, 13 Dec 2026 08:35:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150910;
 b=MeeGT/LOnNVcjTo4XnrzzfMabAfla1h1wbwZfhdx7rE8Yws+IcNmMczYAXbvFCaCUZjM
 KR3u5/GZANSI3TtupBJuNlOjGLAprn3KY+LFHmIkkovsa64eE2EopCofYrLG+fJDOdrpf
 8kiuFQnYvCkn0nBdUfbW8cVBdHEXvgQqzZSbXih2+ebcH/55ilnSb0qb4n73NlDv82wIk
 HFGNEOJNYPqXtAfb1gNn+svwDn4TyWZrVybGr2lbbeXdOJ896tPZxU820RyekniiRtNT0
 +aO2sg82nxNL3SSykWNbMa+EKd1ySuh1cMnQsewPEVojq+5u7WonaW9Zteh20GpOVKg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150910;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=Ffd19Yhk0siAjh1Fg/VlYje/4vdqpn3/u70PPz1aQR4=;
 b=HlAHjquP5DBQSrAFWhg85+ksjGTHF3QdYdFj3CqUnJIWud2oQFHx889PkigYOFGQgsqV
 Cey2MnIxL/h1ZjkEZFTsSPQtQw7ElI3G1koK8qkPQS0zmfWVBfm/5xEzwzRb/9Tm+OGEK
 is4ffYBf2WsoUJHmy3cavy/bFA8mQv4H6z3X7vqfwWMyuuXtMMK48HZWVuaRmz1pvPAE2
 rCFRTwWgl6zCB53jWKkTf0Fh5EKsPEcCLUQBknSffrw6S8dQLjQoZIR0y6YDa2XN4JD64
 ItzzR7dm0PB2Elm8t+0UOH2LW0HeIlfwRK2rGvmP1hXL7xrAk05weFCmNrK4VJKS0HA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 352CC1F0156E;
 Sun, 13 Dec 2026 08:35:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150910;
 bh=Ffd19Yhk0siAjh1Fg/VlYje/4vdqpn3/u70PPz1aQR4=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=OMtsTaeLsZRNGtNXTP2tLl39saW5o519QNlzvu3wjkHia+xVu2OfSaJ2GMcdAsKFb
 7SbWlHtssFpvVfzvKRpjWjzbnyRtKsN79wO+0HV6sveUk23guQUkzJD4gW7Q5Z9raV
 giyN1tACOqP3yCmfy6G2BTXiwd545yMjxmbc9/WT4DoNOfM8WIITC6J+G/APaS45dv
 r59/KXs5cJoqyGcfrqp8Snkk1tuBAu+Uny+dM5zP3YcMLbQ1a3Ic+1K+rayx9lYxj9
 p3CgvpWcivX+cyZvgon3yxBu6UXpLEdZH94vNf8fyqlvIqhDs1r84MT2FIZyjGgSlS
 WW3Ic7LL4Yjsw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B97E653279;
 Sun, 13 Dec 2026 08:35:07 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/7] Add MediaTek MT6983 VCP video decoding and encoding
Date: Sun, 13 Dec 2026 14:05:05 +0530
Message-Id: <20261213-aries-vcp-v1-0-29d691be3039@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqAIBBA0avErBPSyqirRAuzqaaFhZYE0t3TW
 j74/AAOLaGDLgtg0ZOj3UTwPAO9KrMgoykaRCEkF7xkKuXM64O11VxzUchxkg3E/rA40/29+uG
 3u8YN9ZkG8DwvHRYCtG0AAAA=
X-Change-ID: 20261213-aries-vcp-94f51206bd67
To: Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Sumit Semwal <sumits@kernel.org>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>, 
 Philipp Stanner <phasta@kernel.org>, Tiffany Lin <tiffany.lin@mediatek.com>, 
 Andrew-CT Chen <andrew-ct.chen@mediatek.com>, 
 Yunfei Dong <yunfei.dong@mediatek.com>
Cc: linux-media@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-mediatek@lists.infradead.org, dri-devel@lists.freedesktop.org, 
 linaro-mm-sig@lists.linaro.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150905; l=2655;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=Zb5v7kx9u1pop09jonLxUdAB8IzzCtIdUzjMnXyKjxM=;
 b=fD62aFukhCwOM7+WEnL7ackMa/nwDAQL49qS8WyKBZOHgIQewKfnzu+38OKmKIbXlAKpFwI7l
 3nuBwyLqChkCt7pYM3cWcdpKvPk6BdXmWK4xkE8GbRSr4/t1jEA2Z/4
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The video decoder and encoder of the MT6983 (Dimensity 9000) are
programmed by the firmware of the Video Companion Processor. Add the VCP
driver, a stateful V4L2 decoder for H.264 and VP9, and a VCP backend for
the mediatek vcodec encoder.

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (7):
      media: v4l2: Add the MediaTek MT21S tiled NV12 format
      dt-bindings: media: Add the MediaTek MT6983 video decoder engines
      dt-bindings: media: Add the MediaTek MT6983 video encoder engines
      dt-bindings: soc: mediatek: Add the MT6983 VCP
      soc: mediatek: Add the MT6983 VCP driver
      media: mediatek: Add the MT6983 VCP video decoder
      media: mediatek: vcodec: Add the MT6983 VCP encoder

 .../bindings/media/mediatek,mt6983-vdec.yaml       |  102 +
 .../bindings/media/mediatek,mt6983-venc.yaml       |   74 +
 .../bindings/soc/mediatek/mediatek,mt6983-vcp.yaml |   99 +
 .../userspace-api/media/v4l/pixfmt-yuv-planar.rst  |    5 +
 MAINTAINERS                                        |   17 +
 drivers/media/platform/mediatek/Kconfig            |   12 +
 drivers/media/platform/mediatek/Makefile           |    1 +
 .../media/platform/mediatek/mtk-vcp-vdec-h264.h    |  278 ++
 drivers/media/platform/mediatek/mtk-vcp-vdec.c     | 1649 +++++++++++
 .../mediatek/vcodec/common/mtk_vcodec_util.h       |    3 +
 .../platform/mediatek/vcodec/encoder/Makefile      |    1 +
 .../mediatek/vcodec/encoder/mtk_vcodec_enc.c       |   13 +-
 .../mediatek/vcodec/encoder/mtk_vcodec_enc_drv.c   |   61 +-
 .../mediatek/vcodec/encoder/mtk_vcodec_enc_drv.h   |    3 +
 .../platform/mediatek/vcodec/encoder/venc_drv_if.c |   10 +-
 .../platform/mediatek/vcodec/encoder/venc_drv_if.h |    1 +
 .../platform/mediatek/vcodec/encoder/venc_vcp_if.c |  176 ++
 drivers/media/v4l2-core/v4l2-ioctl.c               |    1 +
 drivers/soc/mediatek/Kconfig                       |   10 +
 drivers/soc/mediatek/Makefile                      |    1 +
 drivers/soc/mediatek/mtk-vcp.c                     | 2862 ++++++++++++++++++++
 include/linux/soc/mediatek/mtk-vcp.h               |  120 +
 include/linux/soc/mediatek/mtk_sip_svc.h           |    4 +
 include/uapi/linux/videodev2.h                     |    1 +
 24 files changed, 5494 insertions(+), 10 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-vcp-94f51206bd67

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


