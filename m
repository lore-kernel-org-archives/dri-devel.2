Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C715606A68D
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 11:39:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nwgX2Gen
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7512310E4AB;
	Tue, 22 Dec 2026 11:39:28 +0000 (UTC)
Received: from mail-pj1-f43.google.com (mail-pj1-f43.google.com
 [209.85.216.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B17610E4AB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 11:39:21 +0000 (UTC)
Received: by mail-pj1-f43.google.com with SMTP id
 98e67ed59e1d1-3bb719a2acdso394343a91.1
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 03:39:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797939561; x=1798544361; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
 b=nwgX2GenUeMpltEPazoq3IR3nUZyKbuAEsHceoIL0tu6UIcJeX/VSGr28oFA8OmSEb
 +/9REuyWjhjh7yYm9RTDyym8gid9wSqYMoSB2DrwiWLM6kddMjIGHLJ6S2+CilyUMylL
 H0yXzJ7W7IXpZtEZ0aavb8+6NGWYkH/5xDkjqPDOmfG5PTBecMGrx5q12KDkq7O9qehr
 KrG087L0v7WSR6c6NiLyZVRHhSlVHJwa41q7KkiLa7fS35c1eYoWM8XkEVH0xhQzd/Xe
 geD3nnv4WDvV5ecPGXJg2qoSTFVAA/gAomVPxgkRItwVyN4Px5qPQIkf+oBzsm+gRnvX
 9voA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797939561; x=1798544361;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=7pUxb1CKZHYDGmgG7agXlZB3uUI7ridU89OefLSCVOM=;
 b=OnIHX1a2b6rFb3NnqwmfKcNcCge1psNpZ+EJaPv/zcFh08WoCSemN59OEZaUzKToNY
 FIrPscHY9qYKCjyEjTJxm8JEWFCwcv4bUrhVUZvXi06VuQt3isQygaC2JQ89gG7CpjVK
 w7+bhPhNmvxvkJ5kypFlYbh1bIRF8hJ+K2goXuWmVKhmebXcxcEAa9npcjusSG2K35c2
 k+JWgrZcUPjqsKmkuw+j+wwDsgoA7rnfNhPoYxCfXw7ZYs5Sw++YOiLE2ERUt7h5zAIz
 p6AX0XZoxQE5NpWiGE46vDI8o9lcRzPVtQ0S+f2UnSYrJkDZkSukUc9pocxfi97jkEED
 19WQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHOj7SWQcasut47pMK9n5IIFVtkR13zr0cFVC8wlJUFiZ7DqSahM5QJYpOUyrR52fP/QPU43nRnR4c=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHw1YRqyhkQh4NVocp/s7g2eNZO6V5eP99TTHlQxx3wqyCKNoL2
 XsKS+9XjS/mMlkqvFuegOa7Bbp3JowreW9w86l+fS9WUFOWY5cM0bA8=
X-Gm-Gg: AZFdTZdRK0iclNtpHhoDdWu/i0kphE1EICkdqW/lggScCnSyE1RLl7ljNcTQk9E1Pxu
 Qxso+zzBIeARa6njUavj+1xmnDnNDs3e6h3O6a3vWmk1XW2SZnZUjDlhZ0uI0RECinvx8SGTvdT
 Orq6EJ60KBXO1DMBMny6JGhDCAfcyh126I/eUcTOyRriDsTdbC+ztMDDzYFsl1/XysauJ3OteHG
 dmV2YcNzKwekL3l0CGUMvBGAcXNkXEmaKbmBEsWgDj/SBKjnK9U0UPqqsyuvKunaDUj1SYGWWLa
 U8c6Lc4EFrqTOwJLrczx/xFLFc7OxEljJVYTZe9WoYfZjPM3CmW/YMcKRjA4CZRWTQGZmSYgxLN
 nt1bPVt/KhhvRNjTUWSQRBLh4cNRWwDhCO22r5usrBeTBUiEy1VT6KLawkxhocZ+uGAflRfFcMN
 cfAlXzDLF8ecsEhGQNlB+OsMcI44MoI3CEpQxhrPMWvM/AcQzktsfcoq9QDcsx7LWxTYBlJJboB
 h2cFJk7ozknhu7+xtwRN0qrqNpMwVrekVMT7ltfkxh2fsHw6NSxBNh5ipQ7un+uzDB83jIp+fTR
 8YSGurkKpigF1lJMxNyxELZze38LOU4R2jErgEl5Xo52KXsmkAUZUQfYWDy4Sdh3MsdnSMu8RRO
 IhxzJs4EaDWf1Hw==
X-Received: by 2002:a17:90a:da8f:b0:3bb:7744:67d2 with SMTP id
 98e67ed59e1d1-3bbbb7e0de7mr1630414a91.54.1797939560459; 
 Tue, 22 Dec 2026 03:39:20 -0800 (PST)
Received: from localhost.localdomain
 ([2406:3003:2002:639c:2dc7:b03b:1671:e534])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bb7a433861sm11583277a91.17.2026.12.22.03.39.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Dec 2026 03:39:20 -0800 (PST)
From: Yige Jiang <yigejiang86@gmail.com>
To: David Airlie <airlied@redhat.com>
Cc: Yige Jiang <yigejiang86@gmail.com>, Simona Vetter <simona.vetter@ffwll.ch>,
 Ville Syrjala <ville.syrjala@linux.intel.com>,
 dri-devel@lists.freedesktop.org, intel-gfx@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: [PATCH] agp/intel: Only call intel_gmch_remove() if probe took a
 reference
Date: Tue, 22 Dec 2026 19:39:15 +0800
Message-ID: <rc-900-20261210-vc-476-0b09c02ea4af@gmail.com>
X-Mailer: git-send-email 2.50.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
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

Since commit ebb7c78d358b ("agp/intel-gtt: Only register fake agp
driver for gen1"), intel_gmch_probe() returns 0 to agp_intel_probe()
for gen2 and later graphics before it takes a reference on the shared
intel_private state, and agp_intel_probe() falls back to the native
AGP driver, which matches the 830M/845G/854/855GM/865G host bridges.
agp_intel_remove() still calls intel_gmch_remove() unconditionally. If
root unbinds agpgart-intel while i915 drives the IGD, this drops
i915's reference and tears the GTT state down under it: the scratch
page that cleared GTT entries point to is freed, and
intel_private.driver is set to NULL, which the next i915 GTT update
dereferences. If the unbind comes before i915 probes, the count drops
to -1 and i915's intel_gmch_probe() call returns 1 without running
intel_gtt_init().

Only call intel_gmch_remove() when intel_gmch_probe() returned 1 and
kept its reference. That is the only case in which agp_intel_probe()
leaves bridge->dev_private_data pointing at intel_private; the native
path sets it to NULL.

Fixes: ebb7c78d358b ("agp/intel-gtt: Only register fake agp driver for gen1")
Cc: stable@vger.kernel.org
Signed-off-by: Yige Jiang <yigejiang86@gmail.com>
---
Compile-tested: x86_64, GCC 14.2, W=1, CONFIG_AGP=y CONFIG_AGP_INTEL=y (object only, no new warnings).
Not runtime-tested.
Trigger: root unbinds agpgart-intel via sysfs on an 830M/845G/854/855GM/865G system while i915 drives the IGD.
Found by our LLM-integrated static analysis tool under development.

 drivers/char/agp/intel-agp.c | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/drivers/char/agp/intel-agp.c b/drivers/char/agp/intel-agp.c
index 4c9a79a0bcc5..ddf133798578 100644
--- a/drivers/char/agp/intel-agp.c
+++ b/drivers/char/agp/intel-agp.c
@@ -811,7 +811,9 @@ static void agp_intel_remove(struct pci_dev *pdev)
 
 	agp_remove_bridge(bridge);
 
-	intel_gmch_remove();
+	/* intel_gmch_probe() only takes a reference for the fake AGP driver */
+	if (bridge->dev_private_data)
+		intel_gmch_remove();
 
 	agp_put_bridge(bridge);
 }

base-commit: 15908e5a31434d8e401f705a065ad534c8a6b22a
