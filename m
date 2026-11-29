Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E83A606A31C
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:16:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GqME29zz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 79C2410F1AD;
	Mon, 30 Nov 2026 15:16:39 +0000 (UTC)
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com
 [74.125.82.182])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 410C910E23A
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 14:47:38 +0000 (UTC)
Received: by mail-dy1-f182.google.com with SMTP id
 5a478bee46e88-3863db981d4so13580777eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 06:47:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795963657; x=1796568457; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=5A4KB1mf8CKo9s2bH9Z+qmVIrQ6DAJPSeSFAgK7KHAU=;
 b=GqME29zzl9qAIKoRC8hOYdS9SwqhZtGKErzHcYXflrMVwY9I/M6rm4QRsIchL4Xi4F
 eM6HvIe7DjjpC2giT1zjD9CiC3PL18H0q/AmATmyavL5RVie/ZhL5s4BAOApevMSIvAu
 UIO4MP9US/CPAanJ+8fOJpulH72Hii9XT0tm4ZYfk3EfQigdoXsPiS+M1B/KINp0LJPf
 mZPZ59/nOAkphyyd6O/Z2xweZl99WKS4ZziVXydM9LCTNM1Wtz7TJV7SQGxLOingPZKw
 xKiugw5Z+Qn8NInU2m+oj3p90kjRZK6uWNKymUAb7tbjGwLvoBg+NsdOG+CKbm1hqlMs
 y9Jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795963657; x=1796568457;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=5A4KB1mf8CKo9s2bH9Z+qmVIrQ6DAJPSeSFAgK7KHAU=;
 b=cIZxZEBRCzKS2+AmGQ+xX/KVP2Z2ShIcdBiRef2szjiOCJL+7xqBqXxTBzbaB+ANx2
 LSl1vObx9/qM5sVFHlcv/apJ0bBKupz6avmL5Z7eY0gk14CWAy3b5uxHYgqMJeSKu9Oa
 YZjD87SEBU6TyzysLLuzzoGh6AWWXdJKuLqbyiSfJCwjj3iZcpZtC+q/ScAMDID+313D
 qcH/9xh0Pz72ddKQvoi2gcmo8IF5xzshaX2+4qvQbDw13NX0fPEPO0EVCTDVG4Bb7yXB
 NnjWMEhLunMGyadvdNSOFRNupdwCTJPsTtuuRBud8gAxH3JRP+Gao9nBFWy8vVROXpWO
 zgIA==
X-Forwarded-Encrypted: i=1;
 AL+hErEn8HrqWyLkkWu3A+QtBYhcViTVuDYNdfITkxj0tjhFgaKTECJND00hAUY4ZybUqKCIYceZ+b0+EmY=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+BV+RcDD0Wtni9y51ewGFI4pWuKu4R2Zi+YRV5ikqEkzy4HNsd
 3ackqNAzV7S6bKAnf9XYVQSoPqU4xdQ6nffxKWXBv9A/g7f7mu4j9eUL
X-Gm-Gg: AZFdTZeaeVjkm4+3t9zlA+uGjXdRFI+IBaBMt0UiqmXaDYRack8HmW7MLDTGEF/X9YO
 IRmih/CuA4+dYtrHZs+PJ401JfmwpJr4/g5/eyYimA3P86q1EfjH25d6CTprvY2yt9wRA29RwSm
 AtsISziAYsnhk/HdJw05NFF3MHy4Cs97WWU8u7iwF9g8E+mDQ2GMPnGF87mvj1i7WJSfZez+iKh
 urlJIWvZnmlRVGPn20Asm3XsKSL/k1exIH09m/BajpVoaRbKhffGdbHiNw51pHGCIcFjM4VNGqn
 QfMxx3vYuUBgSJSXc2YWrvn/tEq7V0I7aP59P6uJE6GRlgXr+0jTIcDzU8Xd4jmesS9UzLC78Cp
 HiCgOpyfIRbITKFcLtJD03ADr6/cHW4qYfP2y2ljBXla7nekh36oS4pr4cm9RjogNuA8EPqcxUf
 rQLd4XrSO60Sfcrk0OG3FEj+BhmBBEhT3zf3Dq8K4aywfIbydy20SVZlbVJla+pmK2LIX309zgL
 3jQ+DXJF70BasKZz/uW4OxbgwAKDKKbE8pNjqMB/K2Wm2XlT15qxbrv91CDUbCOuJpYpZxhVjLV
 ST/606EtVzIaNXzGslKfAfSL/sdzxpvOPhnXQ9m00zWs+PmYBfGUBTWWg/xLqiCJPDIhy8k=
X-Received: by 2002:a05:7301:2222:b0:384:2662:a7fe with SMTP id
 5a478bee46e88-3856c9a1180mr27368530eec.1.1795963657360; 
 Sun, 29 Nov 2026 06:47:37 -0800 (PST)
Received: from localhost.localdomain ([210.3.201.132])
 by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-386b9bdafb5sm58430255eec.9.2026.11.29.06.47.35
 (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
 Sun, 29 Nov 2026 06:47:37 -0800 (PST)
From: Ruoyu Wang <ruoyuw560@gmail.com>
To: Tomi Valkeinen <tomi.valkeinen@ideasonboard.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, Rob Clark <robin.clark@oss.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 Ruoyu Wang <ruoyuw560@gmail.com>, Ivy Lopez <skunkolee@gmail.com>
Subject: [PATCH v2] drm/omap: check IRQ wait allocation
Date: Sun, 29 Nov 2026 22:47:21 +0800
Message-Id: <20261129144721.16396-1-ruoyuw560@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

omap_irq_wait_init() allocates an omap_irq_wait object and initializes
its waitqueue and list node immediately. If the allocation fails, the
waitqueue initialization dereferences NULL.

Return NULL when the wait object cannot be allocated and make
omap_irq_wait() report -ENOMEM if it is asked to wait on a missing
object. No wait entry has been installed in that case, so there is
nothing to remove from the wait list.

Fixes: f5f9454c2145 ("staging: drm/omap: use omapdss low level API")
Signed-off-by: Ruoyu Wang <ruoyuw560@gmail.com>
Reviewed-by: Ivy Lopez <skunkolee@gmail.com>
---
Changes in v2:
- Add Fixes tag, as suggested by Ivy Lopez.

v1: https://lore.kernel.org/r/20260606040620.13-1-ruoyuw560@gmail.com/

 drivers/gpu/drm/omapdrm/omap_irq.c | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/drivers/gpu/drm/omapdrm/omap_irq.c b/drivers/gpu/drm/omapdrm/omap_irq.c
index d0f895c..e0fa961 100644
--- a/drivers/gpu/drm/omapdrm/omap_irq.c
+++ b/drivers/gpu/drm/omapdrm/omap_irq.c
@@ -46,6 +46,9 @@ struct omap_irq_wait * omap_irq_wait_init(struct drm_device *dev,
 	struct omap_irq_wait *wait = kzalloc_obj(*wait);
 	unsigned long flags;
 
+	if (!wait)
+		return NULL;
+
 	init_waitqueue_head(&wait->wq);
 	wait->irqmask = irqmask;
 	wait->count = count;
@@ -65,6 +68,9 @@ int omap_irq_wait(struct drm_device *dev, struct omap_irq_wait *wait,
 	unsigned long flags;
 	int ret;
 
+	if (!wait)
+		return -ENOMEM;
+
 	ret = wait_event_timeout(wait->wq, (wait->count <= 0), timeout);
 
 	spin_lock_irqsave(&priv->wait_lock, flags);

base-commit: 4f069ab1ec243e6b60dc438772905855c60774e8
-- 
2.39.5 (Apple Git-154)

