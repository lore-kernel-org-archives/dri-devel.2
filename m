Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D654606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:17:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iYKN2Cb3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 76AAC10F1B5;
	Mon, 30 Nov 2026 15:17:22 +0000 (UTC)
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com
 [209.85.210.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6916A10E0E6
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 07:44:44 +0000 (UTC)
Received: by mail-pf1-f179.google.com with SMTP id
 d2e1a72fcca58-8b32bc605d9so4798486b3a.2
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 23:44:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796024684; x=1796629484; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=kza7XQ81RNd/mdFB7l6SFqqM6Qtavdh/UMxmdbdUDkM=;
 b=iYKN2Cb3kyK48MvW69lb6UDqFvPJ6DamzZo6RQNa2N6kSWmBVN4PGKO/To/JoQcPQX
 BQ2xLprzPxNXpfmye8x18U4bJtz8Ztd4MDXkEuL2cWKBSedVQJir7HHNV2/g8OVUMsNs
 j2vEtjjMuhL/PhrAAQxbZJaO84tYW9Jh4nm2NXhgwkKDFB+RMEwLR2lxySBg6WVWsDcL
 0zjsPIapQo5K3UxxYc94nyPmqb1UKWA/sL/XMkmUtCPYSIb7arYJzdgVYdoSqqgcvfj+
 OypN8Cd/6Mfb9o74UaLB2iIzk4/+XGd+giD2o31gzsSg+JI7AeYPLs2OEbWyRjRhRyCZ
 HmEA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796024684; x=1796629484;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=kza7XQ81RNd/mdFB7l6SFqqM6Qtavdh/UMxmdbdUDkM=;
 b=JvQ45PhPp4vd0NyW4cc81rdwcHA77Y/qDDWfi+JegGn+lRY8mBHZse4vxfUE+npEiD
 +NWigRgWBdkz5kH1iIJ+JQStY2ZWPtWSol+aYP1Q+457KXFVRAD3klECbNOpCLqkeZf0
 ytRGz0+fCTUyO2bdjlLMHLcSOoo+i2gMzwyd/tNrPTpuLTEeqYj1D/t9R3QzJTphjWJj
 pqDTn4qhIcgQG384ftwJgZol/kWAiZgFA1M+Vf6Kb/8NbIWKFaxOKrmedIbITXgt/ckR
 Sx1Dh0O339VCzpioshu9SpJGCgWWYTdUT3qc0lbvfOyOVBi8CPOWKp9MT0tbp9myMi0u
 c79A==
X-Gm-Message-State: APuU4Z/TX3C2PhoTZo7Mt+sJ6GwtHxjlJAXTVC6J9nTQbsHpmI+K+Ks/
 7+HKIKo8csD91ZhmN334I+3GqV5D5dV21M/tihncQ3YCqBszwvoIlaMIPnqEmR6V
X-Gm-Gg: AZFdTZezKItjembaiZKAV8qvk0tVXwE3/jfCkA2YQXP46jQgRbWavdg/hbtZ2wG7j0o
 oc5Qh1zA3v0NwnqYSXdxmdLvIjkZCKVDSUpH+JMGq87s04KQaI/Z0PD3nOgMV6y5VWqS8UA1vNN
 MKifJteNT4M/R2VLXeznsDj4hLdhEX/LjIP9eiddtUx8zqwXxItiPqauaLCQqKxG+1NymvPy3FX
 HQt4mJf98VDMMokvHDM5fGZgoVUoZPnQO+yUGvLfoLD3Eqn9IbgKfHy8ZGwYVSHT7QfoCIKIl1k
 aNSD9zKPDD9n2jSGkxhRejDT222r6K4kvYf/6M8N+3p4XkvzIvxlTYnCNCiAOPDhOyughydnzh4
 Jt7FXpxeiBqxWcLSexkaavhg4Tq6B44/oIxwJirndaUPVQaSO6qUH0ateM5lvNDADVRcZ0dXGZ/
 H+VZv2bdaAngl8HNWFrdJyjJZuPyuXw2ZoaSXjHXBUxdnSozenT1JCyi9jnvQIkudwJiCWrEst3
 0xe3f02wLzbqmLmRBH7d00s6EeHs1825IutS1eZpezFPnUmbKBwLLvPbwqwcFeavxOLh2jtNfyF
 5LVujxLt2L3Xrs2HtQ/+CxtmBKKITs8kpbZzCNcNlsSJ3D2OgMvh9iPUgNtBDt9tCDLXbVfQWS4
 8tA==
X-Received: by 2002:a05:6a00:4d09:b0:8c8:ee55:4e44 with SMTP id
 d2e1a72fcca58-8c8ee555082mr21829266b3a.7.1796024683840; 
 Sun, 29 Nov 2026 23:44:43 -0800 (PST)
Received: from LDYT9Q2G2M ([2a09:bac5:cad0:1caa::2db:4c])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8c87343f83dsm17267692b3a.39.2026.11.29.23.44.39
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 23:44:43 -0800 (PST)
From: Zhiqi Zhang <zhiqizhangg@gmail.com>
To: dri-devel@lists.freedesktop.org
Cc: Jagan Teki <jagan@amarulasolutions.com>,
 Neil Armstrong <neil.armstrong@linaro.org>,
 Dmitry Baryshkov <lumag@kernel.org>, Robert Foss <rfoss@kernel.org>,
 Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Zhiqi Zhang <zhiqizhangg@gmail.com>
Subject: [PATCH 1/4] drm/bridge: lt9611: put DSI nodes on bridge lookup failure
Date: Mon, 30 Nov 2026 15:44:29 +0800
Message-ID: <20261130074432.98185-2-zhiqizhangg@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261130074432.98185-1-zhiqizhangg@gmail.com>
References: <20261130074432.98185-1-zhiqizhangg@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 15:13:06 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

lt9611_parse_dt() keeps references to the remote DSI nodes for the later
MIPI DSI attach step. Probe releases those references through
err_of_put, but that label is only reached after parse_dt() succeeds.

If the next bridge lookup fails, parse_dt() returns directly and leaks
the DSI node references acquired earlier. Release both optional DSI node
references before returning the bridge lookup error.

Fixes: 0c3997b0fec7 ("drm/bridge: lt9611: attach to the next bridge")
Signed-off-by: Zhiqi Zhang <zhiqizhangg@gmail.com>
---
AI assistance disclosure: I found the bug. Codex modified the code.
I reviewed the change.

Build-tested with ARCH=arm64 allmodconfig object builds.
I did not test on hardware.

 drivers/gpu/drm/bridge/lontium-lt9611.c | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/bridge/lontium-lt9611.c b/drivers/gpu/drm/bridge/lontium-lt9611.c
index 619ee6e95c..d5d8151d8e 100644
--- a/drivers/gpu/drm/bridge/lontium-lt9611.c
+++ b/drivers/gpu/drm/bridge/lontium-lt9611.c
@@ -1045,8 +1045,11 @@ static int lt9611_parse_dt(struct device *dev,
 	lt9611->ac_mode = of_property_read_bool(dev->of_node, "lt,ac-mode");
 
 	lt9611->bridge.next_bridge = of_drm_get_bridge_by_endpoint(dev->of_node, 2, -1);
-	if (IS_ERR(lt9611->bridge.next_bridge))
+	if (IS_ERR(lt9611->bridge.next_bridge)) {
+		of_node_put(lt9611->dsi1_node);
+		of_node_put(lt9611->dsi0_node);
 		return PTR_ERR(lt9611->bridge.next_bridge);
+	}
 
 	return 0;
 }
-- 
2.54.0 (Apple Git-157)

