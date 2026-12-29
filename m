Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25207606A690
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 20:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lPHUko6/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 50C0D10F8E4;
	Tue, 29 Dec 2026 20:21:40 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C855310F8AA;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 27F9561894;
 Tue, 29 Dec 2026 20:21:06 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798575665;
 b=VsLZuGnBUBikj3Q9zz+9CTvrZM5BUF1EgUQf1IMn6CQWeJxRiPfrEpuB9XuzPjRSE1iq
 KlPlWGxHWl2fUcsij3aKZeQl+OK8kYi5HHkVVpB9s/dIwuny4r4ycJsGM/9BSBA2UqyUo
 zYdK8xjZy3iwk0/+511U9oEWfbE3JrS5r1YsMy3ZGWQza9NstA7zOerKLdjjN5yFdLruY
 QLvLcCGJlNBpA1ThxbYk9sFwWn0helZSGz2WcRDnEdTTai3IIPyzRYSSZQugA0DtqfWCZ
 EblTefUMH5fNLYhaBL673D5b2clyiTACJ2Udr1V1NlBDPNqXUA03YoNrajYz093SXFA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798575665;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=GdLcx2mJfB+DpQmWEuCVGRqaQfwm624GOClNqyPGZZg=;
 b=ocTpWkaPAtkGvEFj9PI25ZKrQ/dA3Pt8uqzM1PI1HNHc7rZJt235+ThK/YwoLMYE+H9I
 8Ar0AuyrA9jJbiysamnxOHTGAvKkJqjGv9PhUkHfBV15W/msdYY9lwmtX5PDxJhK4gEmx
 7KSfG9mf7IPULKWgnsGe+zk2LynLRF6fatV1VGwj+OueOvtpBhZYjuv3/GmB4YMOaTd0i
 GxCXMmoP0kcoVBb3YNmVyMuZGP85lUUmoJeHuHq0vrNHJSjKItyEX6O6maUvUh2ELtvlJ
 /ZF7R8tU/XYBaWpvWQFfi2C178VldJH/e8NS6yc7cXOWlE2zbv84n+/zA9fGeIe/H2w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 32EA71F000DC;
 Tue, 29 Dec 2026 20:21:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798575665;
 bh=GdLcx2mJfB+DpQmWEuCVGRqaQfwm624GOClNqyPGZZg=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=lPHUko6/K0ke2a5odKYo5/OCw7X12S1JoId8HhJEelqxUm7R9Hjx5L2MBWtu1J9fy
 NR2CcbnncRZDGzqXD2NjtZKuWcIauIbdn5V9ClFtcFqY1tnXd1o0yNe4nNka5mnEDd
 x2M82zKXD2OBdI1Y+SFXTnkoCTg6Z+xlZ7joAhqL3kIDpVxW3c0WfcvBCLH5o1p0nN
 mXvl5JLZTo/vMWPpSxE1+ot5OIU8Nn/WKu4sW/pC/3/G5Kv3yNtBVtCq3EvtMljatT
 o0qhtSGIvpIooW2lYxYzVs8f/TaVIB6jjdWVDy2UJXDDDYOPtMfxyu89e5Cqnw3Cvw
 dzS1BlBofLTdA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id B035558898;
 Tue, 29 Dec 2026 20:21:04 +0000 (UTC)
From: "David R. Hedges via B4 Relay"
 <devnull+linuxdev844.thelittleman.net@kernel.org>
Date: Tue, 29 Dec 2026 14:20:11 -0600
Subject: [PATCH v2 2/6] drm/nouveau/gsp: don't report failed DP AUX
 transfers as completed
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261229-nouveau-dp-fixes-v2-2-bd8c7074ad9e@thelittleman.net>
References: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
In-Reply-To: <20261229-nouveau-dp-fixes-v2-0-bd8c7074ad9e@thelittleman.net>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Dave Airlie <airlied@redhat.com>, Ben Skeggs <bskeggs@nvidia.com>, 
 Lyude Paul <lyude.paul@maintainer.cc>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 "David R. Hedges" <linuxdev844@thelittleman.net>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798575663; l=2326;
 i=linuxdev844@thelittleman.net; s=20261103; h=from:subject:message-id;
 bh=SqzPAPKCuSoMa8NG7FXu+PlQzTScZspdH2iCldy7XaM=;
 b=HAS0oYroZIwQXp26aV1hGFT16e3Y9UtnDsEeaLvHM/K15TC6AuoNdSFX5J85uuqXV/y5ftqnw
 M7dm1jAo0nmDhhCWYWegu3AeqQgWUv6d/VN8AhrSYUUYi2C0cD9Hdn3
X-Developer-Key: i=linuxdev844@thelittleman.net; a=ed25519;
 pk=Cynzuei/w0GLdh3LuNJdvH7aaszLrHSxY5UyujS7l+g=
X-Endpoint-Received: by B4 Relay for linuxdev844@thelittleman.net/20261103
 with auth_id=1397
X-Original-From: "David R. Hedges" <linuxdev844@thelittleman.net>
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
Reply-To: linuxdev844@thelittleman.net
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: "David R. Hedges" <linuxdev844@thelittleman.net>

Commit 9776c0a75a1a ("nouveau/dp: handle retries for AUX CH transfers
with GSP.") put the NV0073_CTRL_CMD_DP_AUXCH_CTRL call in a retry loop
and dropped the check for the call failing.  When RM fails it with
anything other than a retry request, r535_dp_aux_xfer() ignores the
error and returns the reply fields as if a transaction had completed:
replyType becomes the AUX reply, and size and data are copied out.
NVIDIA's own DisplayPort library (EvoAuxBus::transaction() in
open-gpu-kernel-modules) treats a failed AUXCH_CTRL call as a NACK and
ignores the reply.

RM does fail these calls.  On a GA102 with GSP-RM 570.144, replugging
a DP monitor that hasn't come back from DPMS off produces bursts of

  gsp: cli:0xc1d00001 obj:0x00730000 ctrl cmd:0x00731341 failed: 0x0000ffff

(NV_ERR_GENERIC, occasionally NV_ERR_INVALID_DATA), one per AUX
transaction, and the DPCD and EDID reads made during a burst are
judged on whatever the reply fields happen to contain.

Return the error from the control call again, as r535_dp_aux_xfer()
did before the retry loop was added.

Fixes: 9776c0a75a1a ("nouveau/dp: handle retries for AUX CH transfers with GSP.")
Cc: stable@vger.kernel.org
Link: https://gitlab.freedesktop.org/drm/nouveau/-/work_items/515
Signed-off-by: David R. Hedges <linuxdev844@thelittleman.net>
---
 drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
index f5f22173fc2c..953392504413 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/gsp/rm/r535/disp.c
@@ -1101,9 +1101,12 @@ r535_dp_aux_xfer(struct nvkm_outp *outp, u8 type, u32 addr, u8 *data, u8 *psize)
 			msleep(ctrl->retryTimeMs);
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 		} else {
-			memcpy(data, ctrl->data, size);
-			*psize = ctrl->size;
-			ret = ctrl->replyType;
+			/* The reply only describes a transaction if RM completed one. */
+			if (ret == 0) {
+				memcpy(data, ctrl->data, size);
+				*psize = ctrl->size;
+				ret = ctrl->replyType;
+			}
 			nvkm_gsp_rm_ctrl_done(&disp->rm.objcom, ctrl);
 			break;
 		}

-- 
2.55.0


