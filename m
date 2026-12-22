Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BC7E606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:45:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=DttR8g73
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDAF110F063;
	Wed, 23 Dec 2026 08:45:29 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 772AE10EF44
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:11 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-3117f9b9e64so75460eec.0
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961931; x=1798566731; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
 b=DttR8g73KX9mrlGNOes+Uq07CwTZ9sffl3/xowkxMpgiShNHO6fLHugs9vUeIKEcrN
 tCmnm725dF7npN0Nzw6LD969gdwMMZuLCNJOpsQ/1n5ZEY68pOB5igbuJJwuFX1XxxOB
 Pa1adkBwW2jeC+HsrbijyPZv8WN+KXg9d/HKt4l9HLSgVPGfLfzjCGWYy3NkivQMxTvX
 HKdPCPtZXfe8rbGExHeslvq/Ai+z2bXKo+1tC9oc4x2usQTke4PoDGFksbjXW0gQKnP8
 tbosMYWXM3iZ4KKmKgUZDXyzco1bRfe2p+7rhTBtxpmpaSDOIWT+jmd5Ycc0aaA/8hMn
 7i4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961931; x=1798566731;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=l6FmKMUtgUawNSLO+lhHhgEQ9rN/tcUX8TkqUhBdlvc=;
 b=NJv6Ty/KHzH6LB+c01wOV5qx0Fn5KMvNMwrZlgK3Z38Q5TFL5j9x8JrEe7pkm7KaYe
 5lp7kNh0d6qufk2AjelPnJRAhEfJK5Vgeydd9D8v68M5SOB430gSJF0Ne+K87+sluFwb
 pfbmSvbxRbJ4EtcJxiaqcLQowlg6z5hsBZ3dxk5naLkH2J90svC17X12x2LkSBj/zy6d
 mn3htFPGysc3lGW8tTXi0HBimGs/aZUcvPRr2axGxEn0c0+PKlnhaIc3srDU/5AbGthz
 BIyktDrez3OvklZjQ6GX6sdElKSdA9eE+O6UTOQL7fchKGbPzR8oy8D6KkTf9H/ROBY5
 uGyQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEOnO4M3WCxTjANUwtlJ4Azyk5TWikUHhs4tJtE7yJoMblUmhhYYkrw86pVGLA/kP/mDbp6UIlQqaw=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHzvdCliMcB7YUNlJyeSrRkU23c1/YpXyCXXXwRo5K9V5ZqeIcf
 PnJ1T0GCBxusr5jjXQFPAoU10JoXym/yFpd3s8ld9bU7dIaZkrBKgck=
X-Gm-Gg: AZFdTZell30AkeXgUxH3y0fk7tJRcjBiqxu5VNJYjyJw9uNEzTD3PdTcXX2vwPmd6la
 0mwrh2h27Cda2iyK/DtoQtfUtXj30szCT+yAjkJFi+KoAMmR5I784GtgFDxdZp0Ljub+p26ZUrJ
 JbCwFkLiHAidjdgrHC0bbk/+fFtgaA+ez3ZlscFordWBECVgWOeOdfu1J4fKSZzhkzLml8k3RaU
 gpCOidYnkNVEMbgyug+z+u3pd1TzvReD5ijem4czRd2Ws9wNxwP03oqY4XpQDnR+GqZ1LNnK6CE
 NZF+x7OydcmlQlcJvnrdMmydOVg8Y0mx86+ajRCoOKoGDkcQODEkHIYOAvTM5J2D7WZ7eEWNdRN
 hysdPJ+YIx/SZJZ8lsODKVJaop9JspRQvUaTKhPq7uEMHN2sR6HE11l3HMi+ZW5fBm70G5gJ9cJ
 mFZraLrrXj7gEnN6bZUwwbaHjkS7gUe1DyXK+kICPgiI2XyZCruibD/wksON3hSX8ZQ2OUb9Tmg
 HXnUOOk9A//ehsGnnnromRvOb2d8lafHMDfuuxWs5Oa6nOPCdH4qGrA2wodIafEZ6a5JlWGNDjS
 b4STmzIjT9Ncxldmpj8CZMS8dO75/6vPGpxxl4nblg==
X-Received: by 2002:a05:7300:6d22:b0:38a:cb9a:8a8a with SMTP id
 5a478bee46e88-38b278ae65fmr4108521eec.3.1797961930730; 
 Tue, 22 Dec 2026 09:52:10 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.52.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:10 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>
Subject: [PATCH 3/4] drm/amd/display: Fix uninitialized read in
 get_conv_frl_bw()
Date: Tue, 22 Dec 2026 23:19:26 +0530
Message-ID: <20261222175049.1212607-4-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:22 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

get_conv_frl_bw() only writes its two outputs when it finds an FRL sink
behind a converter, but always reads one of them back for its return
value. compute_mst_dsc_configs_for_link() passes in uninitialized
variables, so for any other sink the return value depends on stack
contents.

This has no visible effect today, because the caller also checks
dsc_dec_caps.is_frl, which is not set for MST sinks. But the variables
are also reused for each stream, so an FRL sink's values could later be
applied to the next stream.

Set both outputs to 0 first.

Tested with KUnit. Not tested on AMD hardware.

Fixes: 5c9b8b27a883 ("drm/amd/display: Tie FRL support into amdgpu_dm")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-04300f5e-3be1-4eaf-ab02-d1aa2df32bb9
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
index 84d913b292111..6b5875ae37c23 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_mst_types.c
@@ -1243,6 +1243,9 @@ STATIC_IFN_KUNIT bool get_conv_frl_bw(struct amdgpu_dm_connector *aconnector,
 	unsigned int max_sink_bw_in_kbps = 0;
 	unsigned int dsc_max_sink_bw_in_kbps = 0;
 
+	*bw_in_kbps = 0;
+	*dsc_bw_in_kbps = 0;
+
 	if (aconnector->dc_sink &&
 	    aconnector->dc_link->dc->caps.dp_hdmi21_pcon_support &&
 	    aconnector->mst_downstream_port_caps.bytes.byte0.bits.DWN_STRM_PORTX_TYPE == DOWN_STREAM_DETAILED_HDMI) {
-- 
2.43.0

