Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34F1A606A685
	for <dri-devel@archiver.kernel.org>; Wed, 30 Dec 2026 10:09:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RtLJFV43
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D9F7610EA46;
	Wed, 30 Dec 2026 10:09:06 +0000 (UTC)
Received: from mail-pl1-f179.google.com (mail-pl1-f179.google.com
 [209.85.214.179])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 88BC810E6EB
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 15:24:20 +0000 (UTC)
Received: by mail-pl1-f179.google.com with SMTP id
 d9443c01a7336-2f74b3a1c2bso43468465ad.1
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 07:24:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798557860; x=1799162660; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=99Vw84fJko4e4tv/XkuUSQ5c06+vn8L9Vg9op48LgDA=;
 b=RtLJFV43+8J0ZOgNcH4xuG9usvIjjSnyJRCYKf7S/cB/MOxlFYiQlSgnG9MXiSH8Jq
 lzE6m/6mnbruEBHRkFZ4ku161+8EB1MynxB2Xlsya4yFLmkYkIOE06mBeWPNEXi7Z3tw
 yYll/nnPT2oIDa6kOUmpggrUSDLHcAR1EYJfGoOfJB2oTnAg033chBH4GiHmpyP/EWyf
 6EPNEShGTu7yo0hCwSh1dBMP4+2aSk3wg5G4j6NnqK9UJvyzYDwiMTSA9aCs34cEkNaQ
 R6BHGRNjeWnZ1ViW6g5ySJY6fYlu8DxM19GRLRpbsAbF7N+ml6EPm/C6Xs2+Lhd3aaTR
 WjGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798557860; x=1799162660;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=99Vw84fJko4e4tv/XkuUSQ5c06+vn8L9Vg9op48LgDA=;
 b=Y5+Luxg1Igi332V7tJf56ihjYQgYHfv8rZzx38DO1fX47l3KP43MwNg+JcKpwlcH2c
 r+U6b1qVUYnMzCqJbY1AyEYwdmgYrpASHY1RFHEEds0PfafbzLsi8AZjrtOblaVeIeYm
 o5ubgA1z1OXfmYfmaTT2YIdPMoP3/hNS4J1e3ZwxlfrAx4XEoKEnjBzg2FY+tA2mfZ+x
 ivQQHxBjwxIPJNmV+Dz9ykRdeemXkDbzSFcebKPjk4XsjSGoTq9Bm/6vKI1ZyFrLms3W
 z7JWJ0lSE48AlnueQzFT3TdvA47KFhlNxM7SC7DYpZ6E1zxryY74OWeecd1+qU/ooWKy
 PSOQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHs1lezFQa6YVYNLAtXhbI6ed/HJm54yymIQnJSQoo1EyvNmGd+eGfTybbbzPvNY5vI+NWt6MR7tGs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH5EiotYus1b/pXvB3xjiP6M66iniDOLBqW6ZAoXy3esApM36XU
 6OUbrq9Jv+sMctz9EQNCF+hlBMtPSlHRXowJf5/5e6JgycgOyYPfRXr2
X-Gm-Gg: AZFdTZfB9jNgxSicfO+STulR68UTZH7zv/AwFFK9ZOeq9iE+KdG+g8vdgXdLs336HGT
 n1evcLVHSDwqJBIdC3581Ggf9QIXf72vk2Zg4mD4roLjYf7O+wyttPUKkY9HsXvnRBW50p7qOz1
 3240J4UkQZ5441K6sT9J6Pge4vlK4RcPTZORa8aqlA+LSOQoK9/BJt+hUOKdffBMNYxACjnY7yK
 GdjXN9yLPoxKm0wQeBqijBRFqrv39IO5QEqvIBv2hcZmI9CTYbQy/rNrVFjKZxQdQ7bzmE7VS5Z
 DHlhK9FdCrpO8Ybe+lS1925fizQEMj/GxPvJ7Vg4Vdi2pWjpnjBg6Va/f8x0t7fD5d/gqQfn5L1
 YPKYMBIjqPAQ9r42TgTXBP6vxGTu8WNozzlFme+JkesXuAxpc8NXW6aIOeqvWsISo9XyhLCezjR
 VZjJGvFY0MDCPyge54rndxQisa1hcp7TH5j6qdrpq5Xk5TU+eJyWWco55PFT+6oiRkK5gS8Ahgr
 E9PetpscHM1yrP2fUtQo245DGHdDqLgARAw36RTsLK57dP5xH83626MbQh+VR2IQG+8oRax8Vpl
 vLuAgT4WjDKTnVOhrfSmNGeUZ35pXOeIoClLq1e1M8XN6Po=
X-Received: by 2002:a17:903:9cc:b0:2f7:5749:ada0 with SMTP id
 d9443c01a7336-2f77237526dmr237213115ad.58.1798557859959; 
 Tue, 29 Dec 2026 07:24:19 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f58a19dcd3sm208660235ad.11.2026.12.29.07.24.14
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 29 Dec 2026 07:24:19 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
 Neil Armstrong <neil.armstrong@linaro.org>, Robert Foss <rfoss@kernel.org>,
 Inki Dae <inki.dae@samsung.com>, Jagan Teki <jagan@amarulasolutions.com>,
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
 Jonas Karlman <jonas@kwiboo.se>, Jernej Skrabec <jernej.skrabec@gmail.com>,
 Luca Ceresoli <luca.ceresoli@bootlin.com>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, dri-devel@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: [PATCH 2/2] drm/bridge: samsung-dsim: release endpoint node in
 samsung_dsim_parse_dt()
Date: Tue, 29 Dec 2026 22:23:59 +0700
Message-Id: <20261229152359.1561993-3-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261229152359.1561993-1-congnt264@gmail.com>
References: <20261229152359.1561993-1-congnt264@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 10:08:35 +0000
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

samsung_dsim_parse_dt() obtains the port@1 endpoint node via
of_graph_get_endpoint_by_regs() to parse "data-lanes" and
"lane-polarities", but returns without calling of_node_put().

Release the endpoint node reference before returning.

Fixes: 74629c49e66c ("drm: bridge: samsung-dsim: Implement support for clock/data polarity swap")
Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
 drivers/gpu/drm/bridge/samsung-dsim.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge/samsung-dsim.c
index 480e568dd2c9..45f6d46a6d9f 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -2090,6 +2090,7 @@ static int samsung_dsim_parse_dt(struct samsung_dsim *dsi)
 		if (lane_polarities[1])
 			dsi->swap_dn_dp_data = true;
 	}
+	of_node_put(endpoint);
 
 	return 0;
 }
-- 
2.25.1

