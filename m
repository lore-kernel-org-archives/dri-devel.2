Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBB3606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 23:57:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2rpcdbz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19A7B10EAC7;
	Tue, 22 Dec 2026 23:57:17 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E886E10EA49;
 Tue, 22 Dec 2026 23:57:10 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 9FB0640217;
 Tue, 22 Dec 2026 23:57:10 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797983830;
 b=AgWEZqC3ONEhshbu821A7OFHk6YlyAboefTdgvnZSuQicUwbXvT6788ayV4L3HPA9Isr
 FF0oPRVQ9YrZKLhJxpKj6Vwq7hYu8pNodmqwOttq+XgPN8ueqV8TkIPOzA3gitjEHxE1Y
 FwX8JYSsJcFhfSnfJBNh4hwVXau/gqyLmYvuLvnGEe4rjNMSRObTtjoi2mif360aizHX4
 mNfuzL1lJgdgNmgfUSkE24ZMS7X9HcHMW7l5veDHgyrGXD+KpaW9AXuFAU+wdxZzHRl3M
 5R0WedY2JnwofSW3yQ/OYjkIn14SyK0ocm7e2fQXWzr5baX2dW8KGS+uqtTUc5CK89w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797983830;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=DUa2nkPCnYACWOMN9aQb2xJDxYHzmjMNrLUtv2wzKL0=;
 b=J750CoiNFi7iYz5wq1JuPoBpG2yTATDMrQ5/47kayL85/1gOIkUa9nicc8/HB3sRxJmG
 dUK59YxFfyvQ+XYHagvNqLW1T67IjBlaLfusHEhCDfVYry6XotS7+KcotL5F8uFVnEsdY
 h5FbPxBwqghRgIo+rBLAp5qmu2Nne4HxVYne2ewHSBr1HJj4nOwxQvKVUBGwulsfedMlW
 SZCJ8Kq4yE42mI9aYCqElVCfdd2/fE/2uvOg4wWNgqjPgTEqReNKHHo2J4g2sZ5GXLkxJ
 67CNrB5KRcNxufUhm0JGVYqdplz847id+5EhyZ6MCNa2JP4hE3pJghDry2qHsw+IblQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id E3E391F000D9;
 Tue, 22 Dec 2026 23:57:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797983830;
 bh=DUa2nkPCnYACWOMN9aQb2xJDxYHzmjMNrLUtv2wzKL0=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=i2rpcdbzWy70YqJMVrLA7hL2hFL5Dqk77HjYFaBupf5Y//5VK9TU5qvNu+i3VzUdY
 CPwI32UMgzaR9mkv+DvtsKf7sv+EZy41c+s/iMdZdzUtZ3xT2+qhPS+PwfTlZHOHMF
 5Yw1bfMePY4FRyP3mdjCojuS/35kYgouFtmXyaFdjcO/PIb+Ditm21hyoOGHnj9Oxp
 T3uRmpvTJGCDZMzw2/RiHWxAhQcbEbLZ/C4KPZsjP4fk5LlK6lQCKj1h3Ng94cUBlP
 Qx0Kzr5E2C20nvWMKzpH3RXG71DZFXfJtstBrPhErYfYOjGZ/2BMN7yM0ZKpl74jt0
 5A9xo6Rhon98A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 77CCB56C15;
 Tue, 22 Dec 2026 23:57:09 +0000 (UTC)
From: Erik Peterson via B4 Relay <devnull+emcp.enser.io@kernel.org>
Date: Tue, 22 Dec 2026 23:56:59 +0000
Subject: [PATCH] drm/msm/mdp5: Assign new pipes to planes restored on
 resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261222-b4-drm-msm-mdp5-resume-pipes-v1-1-cf97703e117b@enser.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/zWOQQrCMBBFr1KydrCNpqBXkS6SZjQjNA0zqVRK7
 26iuJjF+3zen00JMqGoa7MpxhcJzbFAd2jUGGx8IJAvrHSr+07rDtwZPE8wSTmfDDDKMiEkSih
 wQWtMb7Q/ta0qisR4p/Wrvw0/lsU9cczVWRvOCoJjG8dQo4rHiGuG/2AtBZI887s+ue/7B/NwP
 yi0AAAA
X-Change-ID: 20261221-b4-drm-msm-mdp5-resume-pipes-9ea55652d300
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Daniel Mack <daniel@zonque.org>, linux-arm-msm@vger.kernel.org, 
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Erik Peterson <emcp@enser.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797983829; l=5246;
 i=emcp@enser.io; s=ultron; h=from:subject:message-id;
 bh=k51VVeYzSmI4zTvY949X5TaIZtqLVUfvdGrKoy+oiOM=;
 b=8ptFa6EeCpIQhXkbgmtEqYrVrCjPEpcVrVlIcpahSJ9EwYC1QvvLuldAt3FiY0HSxeNvLsbBK
 KUZv1PUm/qZDHM5sF3SUNmLwX0+kD4c6zRSizj3sZ9M41XVch7UkW0y
X-Developer-Key: i=emcp@enser.io; a=ed25519;
 pk=5sG48Lul+Vn7OzXu3VZrCWk5uvEFPYMXYnAV0TZR/tY=
X-Endpoint-Received: by B4 Relay for emcp@enser.io/ultron with auth_id=1598
X-Original-From: Erik Peterson <emcp@enser.io>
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
Reply-To: emcp@enser.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Erik Peterson <emcp@enser.io>

drm_atomic_helper_suspend() commits a state with all planes disabled,
which releases their hardware pipes in the MDP5 global state.
drm_atomic_helper_resume() then commits the plane states saved before
that, and these still point at the released pipes. The plane check
keeps a pipe the plane state already has, so after resume the planes
scan out from pipes that the global state records as free. Another
plane can then be given the same pipe, and the next suspend releases
a pipe that no plane owns:

  WARNING: drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c:138 at mdp5_pipe_release+0xf8/0x104
  msm_mdp fd900100.display-controller: PM: device_prepare(): msm_kms_pm_prepare returns -22

On an LG Nexus 5 (MDP5 v1.2) every system suspend after the first one
fails this way.

Keep a pipe only while the global state still assigns it to the plane,
and assign new pipes otherwise. A pipe the plane no longer owns is not
released.

Fixes: ec446d09366c ("drm/msm: call drm_atomic_helper_suspend() and drm_atomic_helper_resume()")
Signed-off-by: Erik Peterson <emcp@enser.io>
---
Tested on an LG Nexus 5 (MDP5 v1.2, video-mode DSI panel) with
next-20261221 plus the pending MSM8974 IOMMU series [1], which the
display needs, and other Nexus 5 fixes. Without this patch, the first of
three s2idle cycles succeeded and the other two failed as above. With it,
10 of 10 short cycles (1 to 6 s) succeeded and the panel came back.

[1] https://lore.kernel.org/r/20261219-msm8974-iommu-upstream-v2-0-12882002dc07@oss.qualcomm.com
---
 drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c  | 17 +++++++++++++++++
 drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.h  |  2 ++
 drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c | 24 ++++++++++++++++++++++++
 3 files changed, 43 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c
index b830910a1619..fba2ab4f65a2 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.c
@@ -119,6 +119,23 @@ int mdp5_pipe_assign(struct drm_atomic_commit *s, struct drm_plane *plane,
 	return 0;
 }
 
+/*
+ * Whether the committed global state still assigns @hwpipe to @plane. A NULL
+ * @hwpipe is trivially owned.
+ */
+bool mdp5_pipe_owned_by(struct mdp5_kms *mdp5_kms, struct drm_plane *plane,
+			struct mdp5_hw_pipe *hwpipe)
+{
+	struct mdp5_global_state *state;
+
+	if (!hwpipe)
+		return true;
+
+	state = mdp5_get_existing_global_state(mdp5_kms);
+
+	return state->hwpipe.hwpipe_to_plane[hwpipe->idx] == plane;
+}
+
 int mdp5_pipe_release(struct drm_atomic_commit *s, struct mdp5_hw_pipe *hwpipe)
 {
 	struct msm_drm_private *priv = s->dev->dev_private;
diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.h b/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.h
index 37485d2fdeba..a99fcb029a8e 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.h
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_pipe.h
@@ -38,6 +38,8 @@ int mdp5_pipe_assign(struct drm_atomic_commit *s, struct drm_plane *plane,
 		     struct mdp5_hw_pipe **hwpipe,
 		     struct mdp5_hw_pipe **r_hwpipe);
 int mdp5_pipe_release(struct drm_atomic_commit *s, struct mdp5_hw_pipe *hwpipe);
+bool mdp5_pipe_owned_by(struct mdp5_kms *mdp5_kms, struct drm_plane *plane,
+			struct mdp5_hw_pipe *hwpipe);
 
 struct mdp5_hw_pipe *mdp5_pipe_init(struct drm_device *dev,
 		enum mdp5_pipe pipe,
diff --git a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c b/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
index 7e878c698247..213628909d53 100644
--- a/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
+++ b/drivers/gpu/drm/msm/disp/mdp5/mdp5_plane.c
@@ -260,6 +260,20 @@ static int mdp5_plane_atomic_check_with_state(struct drm_crtc_state *crtc_state,
 				new_hwpipe = true;
 		}
 
+		/*
+		 * The plane state can name pipes that the global state no
+		 * longer assigns to this plane: drm_atomic_helper_resume()
+		 * commits the plane states saved at suspend, after the
+		 * suspend commit released their pipes. Such pipes are neither
+		 * ours to keep nor ours to release, so assign new ones.
+		 */
+		if (!mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->hwpipe) ||
+		    !mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->r_hwpipe)) {
+			mdp5_state->hwpipe = NULL;
+			mdp5_state->r_hwpipe = NULL;
+			new_hwpipe = true;
+		}
+
 		/* (re)assign hwpipe if needed, otherwise keep old one: */
 		if (new_hwpipe) {
 			/* TODO maybe we want to re-assign hwpipe sometimes
@@ -304,6 +318,16 @@ static int mdp5_plane_atomic_check_with_state(struct drm_crtc_state *crtc_state,
 
 		}
 	} else {
+		struct mdp5_kms *mdp5_kms = get_kms(plane);
+
+		/* see above: pipes we no longer own are only forgotten */
+		if (!mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->hwpipe) ||
+		    !mdp5_pipe_owned_by(mdp5_kms, plane, mdp5_state->r_hwpipe)) {
+			mdp5_state->hwpipe = NULL;
+			mdp5_state->r_hwpipe = NULL;
+			return 0;
+		}
+
 		ret = mdp5_pipe_release(state->state, mdp5_state->hwpipe);
 		if (ret)
 			return ret;

---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261221-b4-drm-msm-mdp5-resume-pipes-9ea55652d300

Best regards,
--  
Erik Peterson <emcp@enser.io>


