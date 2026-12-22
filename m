Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED793606A31A
	for <dri-devel@archiver.kernel.org>; Wed, 23 Dec 2026 08:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MV8b2ldd
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4979910F0E9;
	Wed, 23 Dec 2026 08:47:07 +0000 (UTC)
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E3BCA10EA9F
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 17:51:54 +0000 (UTC)
Received: by mail-dl2-f7.google.com with SMTP id
 a92af1059eb24-13985f8229aso825084c88.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 09:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797961914; x=1798566714; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
 b=MV8b2ldd+EGXNsjG05GRxsGeXpzvY2NtjTJ7nrvcI6fZ2OyRga6FyugREhMC+pGI34
 uf6JgDvLYs9CP/97uaxOAqRTA2etgbpIYVUIeEHZPbdMHZV2zfa2Bxflg2RVDloZ5Yk0
 SBbEREo1vjHpueVn42mWpYMcUedGrrAfbjd5oRtcl3nhTYWyP0FNiCP6LwefF8ykOzJn
 nVJhAGj/zsnd7kE+p4igwsMWLTKXXbGpk0Ve4dpXBcAqcfn7lLXdH+woFhaGGqpFTNkd
 vu5diKRo2S6lON1AvGdK2c+ndDf0E8VMGphLhSjvSUZWZax157odCxLkMQ+CFBE290yK
 DgeA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797961914; x=1798566714;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=T5elsGqxQrnNXbT6NU2ftrggyF+elXezWXBqgPBSMZY=;
 b=VK0X39NUYMSKtzgssJpJuIGHWk3ksl678CXhaqAyLffexxC/a3JRZNSUGeIHSU5gB2
 RUkXyqcZgqBnsZxG+YshsNfh+DMoDNcWsCBTabcWgDk+hoxW0sxYS5riYrf7+W6aL0rg
 qNpx1r6NlcvoGmPbcvw2mDK+TBj8NoIbdOv7juLTeb7crqvIUe3rAo6qzy9w6xiNX/7H
 73xLwrRJbMcjnUUFd/4BemthVMx3p5rfmRKWBkpl6BKBio/daLMIFDKtPTZUyRUwjFH0
 vICDn6MVxDWrBxN4Vz+RvgUU3xwbAwjw7zrXx2Hf/BjyCkQXffR01ay+IdnttqtklTYd
 4Fpg==
X-Forwarded-Encrypted: i=1;
 AL+hErF/BMOqS1s6PzuMdRP7rZT3J+LfdSs4GVMz1eVen3CAOZM2tmtMUqDfPa+3/YsVK9KDg1xju714U54=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGtm6STIM8JkRPFR6CASi0OK1P89867oPRqCfuFFs+a5uyx0rx/
 +wQaSm9wHfDOnF6d1UQNM4QclVPETzOWgyGB11knNYDBseTnqDFNxhg=
X-Gm-Gg: AZFdTZfp88rnMqrLTNL49/q1Bcqm2mmTpvfUldl4NvZ51Yv2TkSkR5GMhIP/SPrHOWt
 cdM8WyDofJv6mnwu0Cw12if0EIZ6SaTkxZj68puia3t5tpyUd+Bsyc3tXu1rgaR6ig8pTKLniC/
 iVIGIbBmvtSpAVId11swZvk+Hf6cS1MbYw1DOEkUx1glinyzX6af+ilh29nYRu6nj7r+mejxoFO
 jOHFL75ruVNElkbArCCikd5aAwdwuEFV3AmDuJRpj6b2Jyp0vTG/rtrq7c2qaYxyoWuKT3jdKZn
 E/kCQByde4TcHrJvo5aKhQz7kqbLl6CTpVixty1torHrCQUTtZ3ReO5c33dM8DjD5KrG4DZeC8J
 u3OzF2Vt2B53vZd2ONzjVYWP1H8iY1w4KrN1ZJJ2pab1utahXYSFaEGA8Xdn+V5zC/ZjfhYsUd+
 oFLKT/Q773lKNSeWQwAVBNn+qLhWg7lSSylwZcp5jH74NGMZCqAGVbj3D9O+7/7ne33yNSJzsn7
 nqspyKkj5FbzSjnBoqd4w4Wim2CCm0frqmN6RoTiPVEqm4onYin7oRKssqL7acGuR0rlsrIAG97
 TNfe4T5vqR730ktk/4GsULI3y1kRiTgW5zzSpjQk+A==
X-Received: by 2002:a05:7300:2d06:b0:35d:4185:5395 with SMTP id
 5a478bee46e88-38b182a1962mr4018131eec.16.1797961914184; 
 Tue, 22 Dec 2026 09:51:54 -0800 (PST)
Received: from localhost ([2a09:bac1:36a0:40::2a5:84])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38adaa0ad4fsm9441980eec.15.2026.12.22.09.51.47
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 09:51:53 -0800 (PST)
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
Subject: [PATCH 1/4] drm/amd/display: Fix EDID leak in
 dm_helpers_read_local_edid()
Date: Tue, 22 Dec 2026 23:19:24 +0530
Message-ID: <20261222175049.1212607-2-muralikrishna2444b@gmail.com>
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

dm_helpers_read_local_edid() returns EDID_BAD_INPUT when the EDID does
not fit in the sink's 2048 byte raw_edid buffer, or when the connector
has no EDID property blob. Neither case frees the drm_edid that was just
read, so it is leaked on every detection of such a sink.

Free it before returning.

Reproduced in KUnit with a 17 block EDID: kmemleak reports the leak
without this patch, and no longer does with it. Not tested on AMD
hardware.

Fixes: 648d3f4d2097 ("drm/amd/display: Add sanity checks for drm_edid_raw()")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Closes: https://sashiko.dev/#/bug/linux-5db7be8c-2e59-46d2-b3bf-37e1b52f73e4
Cc: stable@vger.kernel.org
Signed-off-by: Murali Krishna <muralikrishna2444b@gmail.com>
---
 drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
index 2bab812dd0bc9..bf73d6ba51f54 100644
--- a/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
+++ b/drivers/gpu/drm/amd/display/amdgpu_dm/amdgpu_dm_helpers.c
@@ -1382,8 +1382,10 @@ enum dc_edid_status dm_helpers_read_local_edid(
 		 * count can hide (e.g. HDMI 8K sinks).
 		 */
 		if (!edid || !connector->edid_blob_ptr ||
-		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid))
+		    connector->edid_blob_ptr->length > sizeof(sink->dc_edid.raw_edid)) {
+			drm_edid_free(drm_edid);
 			return EDID_BAD_INPUT;
+		}
 
 		/*
 		 * FIXME: amdgpu_dm today does not consider the HF-EEODB, which
-- 
2.43.0

