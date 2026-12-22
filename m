Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BFC7C606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VlvpbBo4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E8E510F0EB;
	Wed, 23 Dec 2026 08:47:07 +0000 (UTC)
Received: from mail-dy2-f2.google.com (mail-dy2-f2.google.com [74.125.229.2])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 267EA10EA9F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:52:04 +0000 (UTC)
Received: by mail-dy2-f2.google.com with SMTP id
 5a478bee46e88-327b1d5824fso571932eec.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:52:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961923; x=1798566723; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
 b=VlvpbBo4MiAXWrj5vzDH7Stv4OXNk0rH9RfQkz0B6Au7+4e/moW4lCuUmUNyvjUZG9
 ULSTvMlJsyUvNJRDuQP6OVhCX2swMT2UZCcp/phXiGQvxb8IIfP58kYq3XNizMHAOYG0
 1QK5TSg2jD78mssLuAK6ndJF4nGlef+q99Ne3Q6YCfDtTcw+SDlr9RJG9et/E0ya7q4p
 xkS1EViPLnIiajq9ODBkDk6kDVCo5ce0NIeq1qxMPW9NoAyN2CK7PvNQSsKwT4+xkpaj
 j7rKp0jcUBsFysMtLdOfc4daYvrFcnUW87A7gWvuvROGyaWku91Hp7riAsHR9O1R5sOO
 T9Rw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961923; x=1798566723;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=d74AnfPQXbDLTogpRgM6Dqe7HbShCTo4emQPrbVzh1g=;
 b=riMWtLxqIsXQcsAbQDg69d3TdG7xRL1E0FcWUOKafxGAWMksCKTDky/RGyA/z+qvTI
 kinBxZoZ/g+FGJKI7YyicllATVCj2juzg4T+t8LGHryJcnpgtLbfyH5Cob6tho4xOoqv
 sxP5A2mAz9+vZkWrII0Oha4qvGpSsegJsfRrBRzW3HKymub7XUlFur1tnC9F6DdxyLic
 Xwv/EbtA6oKsHc+4vb5cS9q0xD3bskZy3iuku3aj5PK8wvRQ43xI2hYulX4fAnT+zDgQ
 kwGP/+Rv06sQ0YNqMrpm2wvpShkfJES+pzsXbYmLXNerXWzX48UAO8w59tudwkLm/tPj
 hpEA==
X-Forwarded-Encrypted: i=1;
 AL+hErEFCHV8/s4BMjcuglH4PlFs0HJa9FTk0UdMj3Fvwvr5VbMVrf+FmdD1TWk100Vy3XblbeaEQxjstVk=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFt33JphpMlyiH2B5YSdh+0Hp4ft++CEtJEvTnrQfHW3lfmQTGu
 R9+UD5+N+5iRjLjPmXxWtQnbk4SYbX8wGqj98K+w/CShhZ9JwxIkwIs=
X-Gm-Gg: AZFdTZeuVTOP1A4RKNyf2VcmbYisw3MMwSsIXCNxVKdlIrO75Zc7sXFUbqzOLXa2EtH
 3hCK8UFpudNmKKaHdSpcfkQKzgZ0ITvjjwMAq+tak95UqOk8NmdDXPu+ErghXZaP+UcQSLFqdUU
 JoDQLNaRyYekdiu4RaaRnjZDYPK3cVjHdc3e0jJoJZVIGDdssUIcDRRiexn0R1QTePPNw0N42vb
 mrVIELnn2jSu4ztMaS817febXCdG3GhGaAYFehtN/b5+pB2JCAHZhS65t5Sz9RPpYGtmZovtGeV
 o8ov6r46DQ1or7xCizWKkGBXbwTU1RJxI4fLa6XZC3UvSr9Iv9ruMuoN8gTpHdHpOMZk7W3vn40
 IqQPiYeq8COWQIyChaEIif4NXl3NasBprERRz2zUX2o4i8A2MIgihMInMVEcKKjjbIx57DKuzYG
 Xl5CoQZVxSdgg+hMwIJaHAv7x5mpoyuSSa9pqn+bsXjbRX0NRikvXcP+W+XRErZETS4g5nxbyWa
 r9ypEtde0gckv9pOno6MWFc3MWcXskUfsGEScEk7b5ZpNGPv/RyAalcvzpIbUpbzGAevA9KgyV1
 jryjkl9okm4C4GcODrmS/7jYQM2b4qJxB/623I+I260shGhVsfz2ClFxsLVdazA=
X-Received: by 2002:a05:7300:2207:b0:38a:b255:3ca6 with SMTP id
 5a478bee46e88-38b18205e59mr3773176eec.10.1797961923410; 
 Tue, 22 Dec 2026 09:52:03 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.54
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:52:03 -0800 (PST)
From: Murali Krishna <muralikrishna2444b@gmail.com>
To: Harry Wentland <harry.wentland@amd.com>, Leo Li <sunpeng.li@amd.com>,
 Alex Deucher <alexander.deucher@amd.com>,
 =?UTF-8?q?Christian=20K=C3=B6nig?= <christian.koenig@amd.com>
Cc: Rodrigo Siqueira <siqueira@igalia.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Alex Hung <alex.hung@amd.com>,
 Takashi Iwai <tiwai@suse.de>, Fangzhi Zuo <Jerry.Zuo@amd.com>,
 Simon Ser <contact@emersion.fr>, Daniel Stone <daniels@collabora.com>,
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, Sashiko <sashiko-bot@kernel.org>,
 stable@vger.kernel.org
Subject: [PATCH 2/4] drm/amd/display: Clean up the plane when color pipeline
 init fails
Date: Tue, 22 Dec 2026 23:19:25 +0530
Message-ID: <20261222175049.1212607-3-muralikrishna2444b@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
References: <20261222175049.1212607-1-muralikrishna2444b@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 23 Dec 2026 08:44:21 +0000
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

When dm_plane_init_colorops() fails, amdgpu_dm_plane_init() returns
without undoing drm_universal_plane_init(). initialize_plane() then frees
the plane while it is still on the device's plane list. The failed probe
later walks that list: drm_atomic_helper_shutdown() locks the freed
plane, and drm_mode_config_cleanup() calls its destroy hook. The latter
is what KUnit hits:

  BUG: KASAN: slab-use-after-free in drm_mode_config_cleanup+0x9db/0xb40

Call drm_plane_cleanup() on that path.

This needs an allocation failure while the driver loads. It was
reproduced in KUnit with failslab and KASAN. Not tested on AMD hardware.

Fixes: 71bcae3e7a8c ("drm/amd/display: Add bypass COLOR PIPELINE")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-c73cfe01-2981-40a4-9f20-42eb58a1bc98
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
index db07b6d9110c7..4486d4234ce91 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_plane.c
@@ -2324,8 +2324,10 @@ int amdgpu_dm_plane_init(struct amdgpu_display_manager *dm,
 	dm_atomic_plane_attach_color_mgmt_properties(dm, plane);
 #else
 	res = dm_plane_init_colorops(plane);
-	if (res)
+	if (res) {
+		drm_plane_cleanup(plane);
 		return res;
+	}
 #endif
 
 	/* Create (reset) the plane state */
-- 
2.43.0

