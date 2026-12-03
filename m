Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60F2D606A322
	for <dri-devel@archiver.kernel.org>; Fri,  4 Dec 2026 08:00:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=lYZuI7oX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F3D97112D2B;
	Fri,  4 Dec 2026 08:00:04 +0000 (UTC)
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com
 [209.85.128.49])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9440B112B60
 for <dri-devel@lists.freedesktop.org>; Thu,  3 Dec 2026 19:58:38 +0000 (UTC)
Received: by mail-wm1-f49.google.com with SMTP id
 5b1f17b1804b1-4bb70074ab2so1660515e9.0
 for <dri-devel@lists.freedesktop.org>; Thu, 03 Dec 2026 11:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=baylibre.com; s=google; t=1796327917; x=1796932717;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
 b=lYZuI7oXu9nAxXKnweT5ewrcRBVRURzPcvGZ3gHDyOyo3WI6aMGeLxK4mXlBq1kQ7U
 YVhlrrC+KdlWjt/DoIiNXQri1wNJ4uwjj5it1mCdoIBu8nnkoCax4S1AI+mBxRKk8aPc
 qJ2VwgUTVlI+gE8gzKuhFxEGRICn+Hz6dxthKKhUt62s4ihCE1YnYOj6VxX6oJVScOeC
 VRUHnb/vSH4zNaWVpAHPGRwYQ1av9ovFClE3JxfGWP2NR9mRgQeKcauQv6uGksB+M3oV
 5IofNHvB++JL3uoavebUSSUiJYHQA1YOjvsJCXu4OEti/Juy4aipuHZjll+NRQ59B0o/
 h0mg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796327917; x=1796932717;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=3IyQuMonIG4fSHA3+8JroMvD/Km9VxTDPdan78acPsM=;
 b=j3uhW/I0tc2Z/wCP8+dBuPd1/xv0MMAhrnsoyTHDKg99RjV73TJfvot+ZdFo/9mX2Z
 nj4TjSFWqj/V6xDmsO3OkIA5Ni+7NNpE3esjjG0EktOi4VFxpmAZvnHlxIrCDEEbl0OK
 oy7tNLF3VFBZHAJnw8o6svEW8wFlLJYEzkrG87LZXir94icalLnnWVq+wrtIL6fhWppx
 HjtGFodT9UoeE5polt8yDa9aGiUzezPbtMgcvF3v5cdYQ6UpwECvjZDhYU7ACsNV+Wm0
 vfHMLREIF17BfxnkXRKnKXj53LxZSfXjdste7L329T/eNV6KqXd7Dts+QUddbpKInsus
 8r/A==
X-Gm-Message-State: APuU4Z/FH/8stV8s554dWF792uBGOApf23W3sUlRxJtAwnDdcyIefIvK
 rAsLoT/oPR/DMazj7kldzImS7ecscCRunmAlr9Fm04IxnOcnrBpOx93QE3mvJJqA3N0=
X-Gm-Gg: AZFdTZe+fn/WVU73/918k5rMGh2vVsYAztGPMfll08dNbFLVucSwN953xuhttQ9pW+O
 gJT3GYIn1TbDUVgBSjbLDI0KHz0Za5vPsdlmdBCt1b3Gsa/5WjEUR06glCbRX9VYibbaev4/hjX
 QVW3lFvthKsLxHrNcDjkJkpWYiUCHqDnLWkAP6q4clPmbO0EjvKp+bArYsdotZLeg3A7nAb31lM
 sbg7/UsUWwQWYbZvnr/zPuzgfYKfIeUNw+4ZIObbD++eiNeU+K0TXhYxcUxyDC2K3yKBcWBBsvc
 YWR8nzuGEWI+XhLRU8Cx8DuA+jQzZGxjbYXItv/oBSXSZ+t6VpjGnajPHGhwe9nFDVa17mXX69j
 WaO+5niBjrdrynyAF0l+zRdVKgwo8AWYBZ88JB5n9qimUKxwdDx0Nee9vB2HSP+N4UhSiRXb/6h
 3iCerINTc199+lupqoDFz080tzn5jdRA0eURp8Iib2dzD3+m1EDUzuztg2/CvAXdOS0Ay2qnHsz
 YU8krw0PJI6xTwgU06C39AojyxXtA1zEaNrGfDzruzgTI+pWAbETtkYU76Y0nxLVuonEuNIB3XG
 D2KgohB/+kkzHNJ+7CkuYVBmoGab3CcBOKmDiBTx1P9ItGWcsoo=
X-Received: by 2002:a05:600c:4e0d:b0:4a5:e6fd:65e5 with SMTP id
 5b1f17b1804b1-4bb88922a67mr835833205e9.31.1796327917040; 
 Thu, 03 Dec 2026 11:58:37 -0800 (PST)
Received: from [127.0.1.1] ([2a01:e0a:e50:3860::e1d1:d182])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bbe00df154sm109336975e9.14.2026.12.03.11.58.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Dec 2026 11:58:36 -0800 (PST)
From: Guillaume La Roque <glaroque@baylibre.com>
Date: Thu, 03 Dec 2026 20:55:53 +0100
Subject: [PATCH v3 5/9] drm/meson: handle primary plane zpos allocation failure
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261203-meson-g12a-osd2-v3-5-2cf76729b5d5@baylibre.com>
References: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
In-Reply-To: <20261203-meson-g12a-osd2-v3-0-2cf76729b5d5@baylibre.com>
To: Neil Armstrong <neil.armstrong@linaro.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Kevin Hilman <khilman@baylibre.com>, Jerome Brunet <jbrunet@baylibre.com>, 
 Martin Blumenstingl <martin.blumenstingl@googlemail.com>
Cc: dri-devel@lists.freedesktop.org, linux-amlogic@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org, 
 Simona Vetter <simona.vetter@ffwll.ch>, linux-kernel@vger.kernel.org, 
 Guillaume La Roque <glaroque@baylibre.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796327911; l=1177;
 i=glaroque@baylibre.com; s=20261019; h=from:subject:message-id;
 bh=JAb33H75b6b+z2zFEbe1VqdbVRYbU+PBnxiKF8aXqcE=;
 b=k+fVRvg0Wcqr+v4SYgsiOsWJeQshJ9l/QYmp1Tlm2HJ14zBjoLQ+w3uhLWZ0qjg/aVW6vUzlx
 I/zIP0WoN3kDQYvB57hJ5EbhWfho9MLiCV384wCXYtRoa/aTXaNYW3v
X-Developer-Key: i=glaroque@baylibre.com; a=ed25519;
 pk=nMpSg4NT6M6q143E089emouMc+MXpHO9CWmnEUfjhjI=
X-Mailman-Approved-At: Fri, 04 Dec 2026 07:59:46 +0000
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Return the allocation error and clean up the primary plane if its zpos
property cannot be created. Otherwise probe succeeds without the property
that describes the plane's fixed stacking order.

Fixes: fd311d880c76 ("drm/meson: Add zpos immutable property to planes")
Reviewed-by: Neil Armstrong <neil.armstrong@linaro.org>
Signed-off-by: Guillaume La Roque <glaroque@baylibre.com>
---
 drivers/gpu/drm/meson/meson_plane.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/meson/meson_plane.c b/drivers/gpu/drm/meson/meson_plane.c
index 1698aaecee88..f52eefdd19cc 100644
--- a/drivers/gpu/drm/meson/meson_plane.c
+++ b/drivers/gpu/drm/meson/meson_plane.c
@@ -571,7 +571,11 @@ int meson_plane_create(struct meson_drm *priv)
 	drm_plane_helper_add(plane, &meson_plane_helper_funcs);
 
 	/* For now, OSD Primary plane is always on the front */
-	drm_plane_create_zpos_immutable_property(plane, 1);
+	ret = drm_plane_create_zpos_immutable_property(plane, 1);
+	if (ret) {
+		drm_plane_cleanup(plane);
+		return ret;
+	}
 
 	ret = drm_plane_create_blend_mode_property(plane, blend_modes);
 	if (ret)

-- 
2.34.1

