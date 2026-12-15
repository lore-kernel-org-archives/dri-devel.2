Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B82D606A31D
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 12:59:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JOPSk+9j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 42A8410FEB0;
	Tue, 15 Dec 2026 12:59:21 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C62A10FEA4;
 Tue, 15 Dec 2026 12:59:14 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4FE4643FEB;
 Tue, 15 Dec 2026 12:59:14 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9BD61F01567;
 Tue, 15 Dec 2026 12:59:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797339554;
 bh=smujn7xb5YBPn8n2srzutRXTVMvQ2GeBe+/NL91/Q24=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc;
 b=JOPSk+9jCz+aOJmCG7vv4A/Vm9jaTbXCr5ftFqp4OjVPlt09EorU9hwcN4lPcLXEr
 M1iNnfQcapx4S6yD2pa6yr+SO1NDJGLnQf6IkskNMj0KnlSxY20Vr3wQxHAjsUJ/SK
 HKJBD6JjLg9kKRAcLf5qLbqeDVKXEgFHK8q8nd3AKzCx49MPrhxvz5GNDk1qEFqXWg
 88I8rAyLmtFXIP5/LBNpVFP2wXSUN1/lRsU7slaVUxcpKnwGEwKhGnIi9FStrzExXX
 PaVGhiL0j7b7tLE2zXEV8RnUqTnqR2dYqKTUklnu8kG3PEdM8SzQtWXSeAzioVTC5N
 dzkpDG6n0Q5QA==
From: Maxime Ripard <mripard@kernel.org>
Date: Tue, 15 Dec 2026 13:58:43 +0100
Subject: [PATCH v14 08/10] drm/msm/dpu1: Carry the mixers over to created
 CRTC states
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-drm-reset-state-flag-v14-8-40835a6ec943@kernel.org>
References: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
In-Reply-To: <20261215-drm-reset-state-flag-v14-0-40835a6ec943@kernel.org>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, Louis Chauvet <louis.chauvet@bootlin.com>, 
 Haneen Mohammed <hamohammed.sa@gmail.com>, 
 Melissa Wen <melissa.srw@gmail.com>
Cc: Daniel Stone <daniels@collabora.com>, 
 Harry Wentland <harry.wentland@amd.com>, 
 Jocelyn Falempe <jfalempe@redhat.com>, 
 =?utf-8?q?Jonas_=C3=85dahl?= <jadahl@redhat.com>, 
 =?utf-8?q?Michel_D=C3=A4nzer?= <mdaenzer@redhat.com>, 
 Pekka Paalanen <pekka.paalanen@collabora.com>, 
 Sebastian Wick <sebastian.wick@redhat.com>, Simon Ser <contact@emersion.fr>, 
 Victoria Brekenfeld <victoria@system76.com>, 
 Xaver Hugl <xaver.hugl@kde.org>, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Maxime Ripard <mripard@kernel.org>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, freedreno@lists.freedesktop.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=5457; i=mripard@kernel.org;
 h=from:subject:message-id; bh=D7xaEpmQUUDeRHkOS8PfEvxyrTClRtLzKze0x+NEGyA=;
 b=owGbwMvMwCmsHn9OcpHtvjLG02pJDNmKls1O72WZNPv+zrrmvdgm7b9Mo/SdVV/4O9OXqm9Yu
 /rD6oWnOqayMAhzMsiKKbI8kQk7vbx9cZWD/cofMHNYmUCGMHBxCsBENFcy1soWuN5tujhDcsK0
 X1V3GkpY3/5kremXc0y76fR4k7nkzsZEdr/ph72Tkh/HiHIfk5/+jLGaxfWBcopr8fVPEc8XLT+
 41zt+rqY4h8Rh4ZMOv+s8Yq9MezJp+cFp/M9cbxl8e6eVaSYCAA==
X-Developer-Key: i=mripard@kernel.org; a=openpgp;
 fpr=BE5675C37E818C8B5764241C254BCFC56BF6CE8D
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
X-Spam-Status: No, score=-20.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

drm_atomic_commit_fill_with_defaults() builds its commits out of
states created through atomic_create_state() instead of duplicating
the current state. A created CRTC state comes with no mixers, while a
duplicated state carries the ones currently assigned, since the
duplication copies the whole state.

dpu_crtc_atomic_check() only goes through dpu_crtc_assign_resources()
when the mode, the connectors or the color management properties
changed, so a CRTC that keeps its configuration with a created state
runs with no mixers at all.

Copy the mixers of the current state over when the new state has
none, like a duplicated state would have carried them. This is a
no-op for duplicated states, which already have them.

Only do so for a CRTC that stays enabled. dpu_crtc_assign_resources()
returns right after dpu_rm_release() for a disabled one, leaving the
mixers it just released behind in the state it was given, and those
must not be handed over to a new state where the consumers that don't
check the CRTC enablement could reach hardware reassigned since.

Signed-off-by: Maxime Ripard <mripard@kernel.org>
---

To: Rob Clark <robin.clark@oss.qualcomm.com>
To: Dmitry Baryshkov <lumag@kernel.org>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>
Cc: Jessica Zhang <jesszhan0024@gmail.com>
Cc: freedreno@lists.freedesktop.org
---
 drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c | 57 ++++++++++++++++++++++++++++++++
 1 file changed, 57 insertions(+)

diff --git a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
index 77a2d1f6700d..121581a19458 100644
--- a/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
+++ b/drivers/gpu/drm/msm/disp/dpu1/dpu_crtc.c
@@ -1524,24 +1524,64 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 {
 	struct drm_crtc_state *crtc_state = drm_atomic_get_new_crtc_state(state,
 									  crtc);
 	struct dpu_crtc *dpu_crtc = to_dpu_crtc(crtc);
 	struct dpu_crtc_state *cstate = to_dpu_crtc_state(crtc_state);
+	struct dpu_crtc_state *old_cstate =
+		to_dpu_crtc_state(drm_atomic_get_old_crtc_state(state, crtc));
 
 	const struct drm_plane_state *pstate;
 	struct drm_plane *plane;
 
 	int rc = 0;
+	int i;
 
 	bool needs_dirtyfb = dpu_crtc_needs_dirtyfb(crtc_state);
 
+	/*
+	 * The CRC source is set on the current state by
+	 * dpu_crtc_set_crc_source(), and a duplicated state carries it
+	 * over, along with the vblank reference taken for it. A state
+	 * created through atomic_create_state() comes with
+	 * DPU_CRTC_CRC_SOURCE_NONE, which would stall an ongoing capture
+	 * and leak that reference when the capture gets closed, so carry
+	 * them over too.
+	 */
+	cstate->crc_source = old_cstate->crc_source;
+	cstate->crc_frame_skip_count = old_cstate->crc_frame_skip_count;
+
 	/* don't reallocate resources if only ACTIVE has beeen changed */
 	if (crtc_state->mode_changed || crtc_state->connectors_changed ||
 	    crtc_state->color_mgmt_changed) {
 		rc = dpu_crtc_assign_resources(crtc, crtc_state);
 		if (rc < 0)
 			return rc;
+	} else if (crtc_state->enable && !cstate->num_mixers) {
+		/*
+		 * A CRTC that keeps its configuration keeps its mixers.
+		 * A duplicated state carries them over, but a state
+		 * created through atomic_create_state() comes with
+		 * none, so copy them from the current state like a
+		 * duplicated state would, to make sure the checks and
+		 * the commit see the mixers in use.
+		 *
+		 * Only do so for a CRTC that stays enabled:
+		 * dpu_crtc_assign_resources() returns right after
+		 * dpu_rm_release() for a disabled one, leaving the mixers
+		 * it just released behind in the state it was given.
+		 *
+		 * mixer_op_mode isn't copied: _dpu_crtc_blend_setup()
+		 * zeroes it before use, and it can be doing so on the
+		 * current state from the commit tail of a previous
+		 * nonblocking commit while we get here.
+		 */
+		for (i = 0; i < old_cstate->num_mixers; i++) {
+			cstate->mixers[i].hw_lm = old_cstate->mixers[i].hw_lm;
+			cstate->mixers[i].lm_ctl = old_cstate->mixers[i].lm_ctl;
+			cstate->mixers[i].hw_dspp = old_cstate->mixers[i].hw_dspp;
+		}
+		cstate->num_mixers = old_cstate->num_mixers;
 	}
 
 	if (crtc_state->planes_changed || crtc_state->zpos_changed) {
 		if (dpu_use_virtual_planes)
 			rc = dpu_crtc_reassign_planes(crtc, crtc_state);
@@ -1580,10 +1620,27 @@ static int dpu_crtc_atomic_check(struct drm_crtc *crtc,
 
 		if (!pstate->visible)
 			continue;
 
 		dpu_pstate->needs_dirtyfb = needs_dirtyfb;
+
+		/*
+		 * The bandwidth and clock of a plane are only computed
+		 * when it is committed, so the performance check below
+		 * relies on a duplicated state carrying the ones of the
+		 * current state. A created plane state comes with none,
+		 * which would make the check see a CRTC that needs no
+		 * bandwidth and lower the interconnect vote at the end of
+		 * the commit while the planes keep being scanned out.
+		 */
+		if (!dpu_pstate->plane_fetch_bw && !dpu_pstate->plane_clk) {
+			struct dpu_plane_state *dpu_old_pstate =
+				to_dpu_plane_state(drm_atomic_get_old_plane_state(state, plane));
+
+			dpu_pstate->plane_fetch_bw = dpu_old_pstate->plane_fetch_bw;
+			dpu_pstate->plane_clk = dpu_old_pstate->plane_clk;
+		}
 	}
 
 	atomic_inc(&_dpu_crtc_get_kms(crtc)->bandwidth_ref);
 
 	rc = dpu_core_perf_crtc_check(crtc, crtc_state);

-- 
2.56.1

