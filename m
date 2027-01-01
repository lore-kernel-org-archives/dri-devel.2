Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E308D606A31F
	for <dri-devel@archiver.kernel.org>; Sat,  2 Jan 2027 10:50:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VqfjfZGB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 39A6B10EA9A;
	Sat,  2 Jan 2027 10:50:08 +0000 (UTC)
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com
 [209.85.221.52])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 82EF710F556
 for <dri-devel@lists.freedesktop.org>; Fri,  1 Jan 2027 00:21:22 +0000 (UTC)
Received: by mail-wr1-f52.google.com with SMTP id
 ffacd0b85a97d-4ef523ef9aeso7439622f8f.1
 for <dri-devel@lists.freedesktop.org>; Thu, 31 Dec 2026 16:21:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798762881; x=1799367681; darn=lists.freedesktop.org;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=HT7gqoqPuJd8t5Xbz4vSRXIauDopnY6mrtf7bQ3QhEM=;
 b=VqfjfZGBX6STQJ/CO+xWnmI+zR7Ke9JR5fvJZ6fb0fnTdsV+qMaBxkay4BoZQQ0fFC
 XpgbxLkuRunwN0wWOnU+hjYbdf3kV7eZq18OirKWyp4ECZv2TpvJhicxK/8vOYS58w0P
 ujhCbqdENDwCz2r81Sta5eManPnuY6hsaSeNMfFto6n5Cyj74bojuiOymUabCGDSip11
 pZydtLvCC0a/lc9P1KTVgdQURKuUwX0VMEiWGZULdRUplH6qrim6j86x4cCRpAxkRtCJ
 m/KSkrLrZxel8080qC9I5NMf2wtaETbdv5E/nof05aGrWVTaV9ZnEOcajK72mxG56gcs
 uIrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798762881; x=1799367681;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=HT7gqoqPuJd8t5Xbz4vSRXIauDopnY6mrtf7bQ3QhEM=;
 b=rGEcrr8XlvITyyeY/7nCOl0pSQD+l1uKTGpc6uEUtV7cYvzCnEB15nsTozlY70hmjZ
 diXM8kE8zceiD0qTFDHcahM9yTc5UKVe/Up7wIf+DEjsIHLsfdWcc10RXkr2gYk/Ag9H
 eW8ePlrhLjtaeZxMAFD+tiE1hEPzr9JXXwLDCNGCThLIWSusDazpW2er+2NCRGwvgjrR
 NIqM5W2BBKYjlRlWYJeF63WzjjaKi6kTbqFbNLfZ4SF2QAwFd+a9Df48nuHThFf4l1L3
 VnGRKNFdGLUGol3Dy67fMvvpcEIuMm8foarYFylbTS+y3kQqc3rwGNUETPGi1S3dChBs
 s5Lg==
X-Forwarded-Encrypted: i=1;
 AL+hErFBYjEbnGPLc2nfdK0gISWEE0cfPYWB8nsdoim88myEoXcTql091KPOBnEG1XHDb1hMJ+o4ZmnCXdU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGpA6XU5XPQVDNDmR0s06+d2wiSDf9PyMRFo48bHZUDpNYcyg9u
 OiiklktkEhAXj70qB3VK/0r7uELvRij+qNDKYgu9LFBH/DiE1ZeLbJeZ
X-Gm-Gg: AZFdTZfiNQ5smy4tyTe6Wx1mVNDC2bu+y77q/2c14WJzNXVCsbFeu7z5ygeTEpQd+oK
 2SLOU+SHquOxn6Xq6u7Ab9OVVZQtyxH2P2QKzPY87L+936neB3LeAFKwZ4nxO4kqmddM7h5UcBp
 iGsuZGvCsoZNE4ThxYgwv8wt1T+nD4dgVuFiS2fkXUOnEt3RKfNsAKegtgAboT4AoPMuK9cIUZn
 37XVlj687OUjwJH1kdpI5U3wsDm9WL7Y1k+NW23/mgW7cNNS+uyQLaF9bVP7XyFhwU+WWgkZdl4
 6+eE/H6zs6cRVJzSIeiYvYjcF/iaWQxkqKzSgfqr9HctD+xE0RxLEmtZeqFETynkMQbmmRiIbdM
 6YXhRGuBSMzTSZF2MQkcBidUDsQIUkMv2iyumD6okQ6gn830xawKwUrFCD2pWOqbAi/SNvsMBNC
 Q8Um+gx/l2EANvJHkUiCAPIi3YTnLmTDSqT2ZQoytTlVUpuSij0lrp+LQxYyUPmj0Q89Fk7A6z5
 Nm2BYEzxQR9TRsOaojc4YtNzZnlr10xokBo9j498peImdW8DpSo6EeUEPRb7QYxlTd8L13s3yfW
 faobe3WCAvPTvHJ/IUjwb7IJPMdlMAC3myhytJBXD5GCU1fvTUKaI7GhXA==
X-Received: by 2002:a05:6000:1843:b0:4ed:dc99:c51f with SMTP id
 ffacd0b85a97d-4f00dbfff8dmr48869327f8f.23.1798762880796; 
 Thu, 31 Dec 2026 16:21:20 -0800 (PST)
Received: from [192.168.0.13] ([24.133.120.15])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ef86d7efacsm72849226f8f.38.2026.12.31.16.21.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Dec 2026 16:21:20 -0800 (PST)
From: =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
Date: Fri, 01 Jan 2027 03:21:12 +0300
Subject: [PATCH 1/2] drm/radeon: Bound relocation indices by the number of
 relocations
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20270101-radeon-reloc-idx-v1-1-2ccc54b3363c@gmail.com>
References: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
In-Reply-To: <20270101-radeon-reloc-idx-v1-0-2ccc54b3363c@gmail.com>
To: Alex Deucher <alexander.deucher@amd.com>, 
 =?utf-8?q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, stable@vger.kernel.org, 
 =?utf-8?q?Orkun_Emin_Sar=C4=B1?= <sariorkunemin@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798762878; l=3747;
 i=sariorkunemin@gmail.com; s=20261103; h=from:subject:message-id;
 bh=YapKF1/ZXN5e1JAf8ylx0MF0r/RdWQj6dxtTEUnVlnA=;
 b=+AAyYB1DT9A+EfVI/UWSsdKjSgeEE9cXx86YzFwlQmrOCA+qET+ivrqgLAzYlFUWalYgSKMfQ
 9oc6w3M20GgAwQ+MCMR7cL4d8M7tL0TsvuMcN5dSJPVOQ8ty6cQKgz/
X-Developer-Key: i=sariorkunemin@gmail.com; a=ed25519;
 pk=MJ3Y3somkGDQVAXOSR189QAqWOcfzYCRkL1cSQgJXnE=
X-Mailman-Approved-At: Sat, 02 Jan 2027 10:47:57 +0000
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
X-Spam-Status: No, score=-15.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

radeon_cs_parser_relocs() allocates length_dw / 4 relocations for the
RELOCS chunk, but the relocation index taken from the command stream is
only checked against length_dw itself before it is used as
&p->relocs[idx / 4]. Nothing requires length_dw to be a multiple of 4,
so with length_dw = 4 * n + 1..3 an index in the last partial group
selects p->relocs[n], one past the end of the array.

With length_dw = 1 there are no relocations at all and p->relocs is
ZERO_SIZE_PTR, so the first packet with a relocation makes the parser
dereference it. With a larger chunk the parser reads a struct
radeon_bo_list past the allocation and uses its robj pointer. Any user
with access to the render node can do this on the non-VM CS paths, and
on the UVD and VCE rings, which have the same check.

Check the index against the number of relocations that were actually
set up. The UVD and VCE helpers no longer need relocs_chunk.

Fixes: 771fe6b912fc ("drm/radeon: introduce kernel modesetting for radeon hardware")
Cc: stable@vger.kernel.org
Assisted-by: Claude:claude-opus-5-5
Signed-off-by: Orkun Emin Sarı <sariorkunemin@gmail.com>
---
 drivers/gpu/drm/radeon/radeon_cs.c  | 4 ++--
 drivers/gpu/drm/radeon/radeon_uvd.c | 6 ++----
 drivers/gpu/drm/radeon/radeon_vce.c | 6 ++----
 3 files changed, 6 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/radeon/radeon_cs.c b/drivers/gpu/drm/radeon/radeon_cs.c
index 2b3a2e3377..cba3df29d1 100644
--- a/drivers/gpu/drm/radeon/radeon_cs.c
+++ b/drivers/gpu/drm/radeon/radeon_cs.c
@@ -877,9 +877,9 @@ int radeon_cs_packet_next_reloc(struct radeon_cs_parser *p,
 		return -EINVAL;
 	}
 	idx = radeon_get_ib_value(p, p3reloc.idx + 1);
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		radeon_cs_dump_packet(p, &p3reloc);
 		return -EINVAL;
 	}
diff --git a/drivers/gpu/drm/radeon/radeon_uvd.c b/drivers/gpu/drm/radeon/radeon_uvd.c
index ded5747a58..adf3416f20 100644
--- a/drivers/gpu/drm/radeon/radeon_uvd.c
+++ b/drivers/gpu/drm/radeon/radeon_uvd.c
@@ -562,18 +562,16 @@ static int radeon_uvd_cs_reloc(struct radeon_cs_parser *p,
 			       int data0, int data1,
 			       unsigned buf_sizes[], bool *has_msg_cmd)
 {
-	struct radeon_cs_chunk *relocs_chunk;
 	struct radeon_bo_list *reloc;
 	unsigned idx, cmd, offset;
 	uint64_t start, end;
 	int r;
 
-	relocs_chunk = p->chunk_relocs;
 	offset = radeon_get_ib_value(p, data0);
 	idx = radeon_get_ib_value(p, data1);
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		return -EINVAL;
 	}
 
diff --git a/drivers/gpu/drm/radeon/radeon_vce.c b/drivers/gpu/drm/radeon/radeon_vce.c
index ed631c0e5e..71bc060803 100644
--- a/drivers/gpu/drm/radeon/radeon_vce.c
+++ b/drivers/gpu/drm/radeon/radeon_vce.c
@@ -470,18 +470,16 @@ int radeon_vce_get_destroy_msg(struct radeon_device *rdev, int ring,
 int radeon_vce_cs_reloc(struct radeon_cs_parser *p, int lo, int hi,
 			unsigned size)
 {
-	struct radeon_cs_chunk *relocs_chunk;
 	struct radeon_bo_list *reloc;
 	uint64_t start, end, offset;
 	unsigned idx;
 
-	relocs_chunk = p->chunk_relocs;
 	offset = radeon_get_ib_value(p, lo);
 	idx = radeon_get_ib_value(p, hi);
 
-	if (idx >= relocs_chunk->length_dw) {
+	if (idx >= p->nrelocs * 4) {
 		DRM_ERROR("Relocs at %d after relocations chunk end %d !\n",
-			  idx, relocs_chunk->length_dw);
+			  idx, p->nrelocs * 4);
 		return -EINVAL;
 	}
 

-- 
2.98.0

