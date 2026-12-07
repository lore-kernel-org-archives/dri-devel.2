Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E33D606A31F
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 00:56:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Unba9tSf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3B89710E795;
	Mon,  7 Dec 2026 00:56:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2A4610E795;
 Mon,  7 Dec 2026 00:56:30 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 3495160D11;
 Mon,  7 Dec 2026 00:56:30 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796604989;
 b=nQUEb9rdR3JWiLkCGyIxVTzgKRgtNXnf7JB5qvJq3xrh0yHhETCDoxdnzg4ESQsGkIeQ
 slaPX2NAQY46IvGqf8yx+gs3ar2fq5IQwCQ7uZBdvBBNfOzMN/0xYanEnh9ChrzfC8OSN
 9G6tIC/QbVg3WXen21Av5frrak3Vi060LeBZFBloDHGUWxMK6Lo1/i4+0VV12sgFYWFvo
 6iKOa7L+Bl3kURrWBPD4sf3VUY9xbjBByUEPQfQM6w3ewcYWAC0oITvVaa5DTReFXn7Xq
 KCq4WuNyuqk2w5Kxyv6SZJQULdN7fXPC9gGVSBnbaMOtlxlOQz2zxQY0KVBpnHzwPdQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796604989;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=Q67TghQtwiLPWJhr2WmG4vNDnjmJRrhxL9CawgXfTW8=;
 b=TpyyDCSXrUilrQIKztx1vrllt9igmS6FQ4EVRgnBocrmzInkGi8SksDCFteE7e7jzOtT
 X5bNPH+XxuArswBmphgnzg/JYtvCiVLneQUmLXuUCYTxipLE49AvpeBzDv0i13P56ihEl
 Zkjjte7uBHFmKdYBfbJJ5cosdjbPoEIDkCQIlUxnwEtdkRz4xCEvvrPW+LHLNBBGO6+t/
 9vu+Sv6yJq606YWwsAay8bpeKpnHBmrb5qThdYJ4jGrhi9uxS48/aAPzf8oOIjAbapmpY
 A1q8FLY3NT4xl7H5cW3UsdTwUPVosgxOLT60pHrS1Y1SRbxL+6sn7R95hfLZi9a2zLA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 3D0B71F00A07;
 Mon,  7 Dec 2026 00:56:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796604989;
 bh=Q67TghQtwiLPWJhr2WmG4vNDnjmJRrhxL9CawgXfTW8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=Unba9tSfEijT57Hik88lvYDZQB+hP0RC+kT2kXZQDfOp7Ee4lYcLJHNCCu9nvuHwp
 Ko7gveXKoZNAJ7p+6r2PgA/z9T3YNntzht0uEAnoRW/5v1aIcZ7HMZgHjzteORlyOO
 1+3OcSLu0CWmUia2/lYAYlmRrlfqCmUHuZpNO/gtFp8aJe94FOqEzZeVveXtDsugpF
 xAchIUvaesKNNTV1ZHLa7q++hYowp+PIl4/tmEmz/DvbuPtye4BRBTwIi2wuJubZ7h
 kMNasdB47BR5j06hXagnR8D2BBV+8GSCWOyKg7PuNcNcuz9RMOVKI6Rr2byWB5E2bh
 lIeFGpa8IscqQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C0F8950A13;
 Mon,  7 Dec 2026 00:56:28 +0000 (UTC)
From: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
Date: Mon, 07 Dec 2026 10:56:17 +1000
Subject: [PATCH v5 1/3] drm/nouveau: only apply DSM side effects to bound
 devices
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-nova-nouveau-gsp-v5-1-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
In-Reply-To: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 nova-gpu@lists.linux.dev, Dave Airlie <airlied@redhat.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=6397; i=airlied@redhat.com;
 h=from:subject:message-id;
 bh=CeOZPB/g4rsNCiHvL0bELKwEkscO7XwBiFPQ+NYpbuo=;
 b=owEBbQKS/ZANAwAKAQx081l5xIa+AcsmYgBrFgQ7z1vHlQ10D3cm6BtUjyQOA5wx4soTC6+wd
 JGyvUBkMy2JAjMEAAEKAB0WIQQQptkdobBb0p9t66wMdPNZecSGvgUCaxYEOwAKCRAMdPNZecSG
 vu0xD/9Z74fvKEdUot/n/IxC7b//4FWq54zsOK3w52Y2+SBk7odZIAGM+AOdm8tU2GtTzp0oDbz
 fJB4Cgw8HQ3vZmxGYqN95ucH08v0kQVi85c1BtL0wrJMYmbQJCbUAfSPEzJD4ymXY9tlaZEAteq
 ldxXUqSmmAsvQJoyQpaiV53Xc7kfd+hWCEdlw9QT0uZRWsNrXFjChqZM/yYGzB85Kr+InwNPniO
 +WB7mellgURVNwViIdXsHagpPsbeTbMKRTSxdRgmtzQubrI0x6drtIYfT+kcAXElZJe1/Uxlah4
 F0VpdzY6/VidF1RRoDOdFz9rRACcgQJNXZ4Lt/zjy8e42KlwZESVuDRZNj2gUDJesC7DrY+hN7A
 FeTcF9wDH8VGSST+0bhpPWSglMwnpNcQv9gBplQaUcM7qsDmiB4bkNnyNnQ8OloSR/cmvVnL+pp
 DhWUJB+flazDTFJ7Ec2mHD/hbHA+jZy1u6dRSoEP99NXSMgyH+BzpjiEMZ4Gnnl98rg0vGWYV8k
 IydxqxTkgknfi1nD0D+lpRl/W634KEiYqroFmNys4uwdDi9It7jgT0ECY59HgAQqrN33Cp62RVG
 IPU3Z39lCh+hHn7QeUQUGNlEUW7TYV+8XQVM8Ig1NLWoH5J2haKVzLKw00kIEvShQgcvXgGgPAu
 vwrZqNHmZETGsOA==
X-Developer-Key: i=airlied@redhat.com; a=openpgp;
 fpr=10A6D91DA1B05BD29F6DEBAC0C74F35979C486BE
X-Endpoint-Received: by B4 Relay for airlied@redhat.com/default with
 auth_id=1321
X-Original-From: Dave Airlie <airlied@redhat.com>
Content-Transfer-Encoding: 7bit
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
Reply-To: airlied@redhat.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dave Airlie <airlied@redhat.com>

nouveau_register_dsm_handler() runs at module init, before any device
is probed, and has two side effects that outlive it:

- nouveau_dsm_pci_probe() disables D3cold for every NVIDIA display
  device whose upstream bridge does not participate in D3, including
  devices that are not bound to nouveau, and nothing re-enables it:
  pdev->no_d3cold cannot be cleared from sysfs.

- vga_switcheroo_register_handler() claims the global handler slot
  even if nouveau ends up bound to zero devices, e.g. because all of
  its GPUs are bound to another driver such as vfio-pci, blocking
  later registrations, which return -EINVAL.

Move the D3cold workaround into probe(), so that it only applies to
devices nouveau actually binds, and claim the vga_switcheroo handler
from the first successfully bound device instead of at module init.
DSM detection itself stays at module init, since its results are
consumed during probe().

This also prepares for leaving GSP-capable GPUs to the nova-core
driver, where nouveau would otherwise cap the handed-off GPU at
D3hot and occupy the handler slot with no bound devices.

Signed-off-by: Dave Airlie <airlied@redhat.com>
---
 drivers/gpu/drm/nouveau/nouveau_acpi.c | 31 ++++++++++++++-----------------
 drivers/gpu/drm/nouveau/nouveau_acpi.h |  2 ++
 drivers/gpu/drm/nouveau/nouveau_drm.c  | 10 +++++++++-
 3 files changed, 25 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_acpi.c b/drivers/gpu/drm/nouveau/nouveau_acpi.c
index 9e6906490db5..a42d54a61fa8 100644
--- a/drivers/gpu/drm/nouveau/nouveau_acpi.c
+++ b/drivers/gpu/drm/nouveau/nouveau_acpi.c
@@ -225,12 +225,10 @@ static void nouveau_dsm_pci_probe(struct pci_dev *pdev, acpi_handle *dhandle_out
 
 	*has_pr3 = false;
 	parent_pdev = pci_upstream_bridge(pdev);
-	if (parent_pdev) {
-		if (parent_pdev->bridge_d3)
-			*has_pr3 = pci_pr3_present(parent_pdev);
-		else
-			pci_d3cold_disable(pdev);
-	}
+	if (parent_pdev && parent_pdev->bridge_d3)
+		*has_pr3 = pci_pr3_present(parent_pdev);
+
+	/* D3cold is kept disabled for bound devices in nouveau_drm_probe(). */
 
 	dhandle = ACPI_HANDLE(&pdev->dev);
 	if (!dhandle)
@@ -263,7 +261,7 @@ static void nouveau_dsm_pci_probe(struct pci_dev *pdev, acpi_handle *dhandle_out
 	}
 }
 
-static bool nouveau_dsm_detect(void)
+void nouveau_dsm_detect(void)
 {
 	char acpi_method_name[255] = { 0 };
 	struct acpi_buffer buffer = {sizeof(acpi_method_name), acpi_method_name};
@@ -275,7 +273,6 @@ static bool nouveau_dsm_detect(void)
 	bool has_power_resources = false;
 	int vga_count = 0;
 	bool guid_valid;
-	bool ret = false;
 
 	/* lookup the MXM GUID */
 	guid_valid = mxm_wmi_supported();
@@ -307,7 +304,6 @@ static bool nouveau_dsm_detect(void)
 		nouveau_dsm_priv.optimus_detected = true;
 		nouveau_dsm_priv.optimus_flags_detected = has_optimus_flags;
 		nouveau_dsm_priv.optimus_skip_dsm = has_power_resources;
-		ret = true;
 	} else if (vga_count == 2 && has_mux && guid_valid) {
 		nouveau_dsm_priv.dhandle = dhandle;
 		acpi_get_name(nouveau_dsm_priv.dhandle, ACPI_FULL_PATHNAME,
@@ -315,22 +311,22 @@ static bool nouveau_dsm_detect(void)
 		pr_info("VGA switcheroo: detected DSM switching method %s handle\n",
 			acpi_method_name);
 		nouveau_dsm_priv.dsm_detected = true;
-		ret = true;
 	}
-
-
-	return ret;
 }
 
 void nouveau_register_dsm_handler(void)
 {
-	bool r;
+	static atomic_t registered;
 
-	r = nouveau_dsm_detect();
-	if (!r)
+	/* Called from the first successfully bound device: nouveau must not
+	 * claim the vga_switcheroo handler slot while it owns none, e.g.
+	 * when all of its GPUs were left to another driver.
+	 */
+	if (atomic_xchg(&registered, 1))
 		return;
 
-	vga_switcheroo_register_handler(&nouveau_dsm_handler, 0);
+	if (nouveau_dsm_priv.optimus_detected || nouveau_dsm_priv.dsm_detected)
+		vga_switcheroo_register_handler(&nouveau_dsm_handler, 0);
 }
 
 /* Must be called for Optimus models before the card can be turned off */
@@ -355,6 +351,7 @@ void nouveau_unregister_dsm_handler(void)
 		vga_switcheroo_unregister_handler();
 }
 #else
+void nouveau_dsm_detect(void) {}
 void nouveau_register_dsm_handler(void) {}
 void nouveau_unregister_dsm_handler(void) {}
 void nouveau_switcheroo_optimus_dsm(void) {}
diff --git a/drivers/gpu/drm/nouveau/nouveau_acpi.h b/drivers/gpu/drm/nouveau/nouveau_acpi.h
index bc3ccca7b338..32e70ed88927 100644
--- a/drivers/gpu/drm/nouveau/nouveau_acpi.h
+++ b/drivers/gpu/drm/nouveau/nouveau_acpi.h
@@ -9,6 +9,7 @@ struct drm_edid;
 #if defined(CONFIG_ACPI) && defined(CONFIG_X86)
 bool nouveau_is_optimus(void);
 bool nouveau_is_v1_dsm(void);
+void nouveau_dsm_detect(void);
 void nouveau_register_dsm_handler(void);
 void nouveau_unregister_dsm_handler(void);
 void nouveau_switcheroo_optimus_dsm(void);
@@ -18,6 +19,7 @@ void nouveau_acpi_video_register_backlight(void);
 #else
 static inline bool nouveau_is_optimus(void) { return false; };
 static inline bool nouveau_is_v1_dsm(void) { return false; };
+static inline void nouveau_dsm_detect(void) {}
 static inline void nouveau_register_dsm_handler(void) {}
 static inline void nouveau_unregister_dsm_handler(void) {}
 static inline void nouveau_switcheroo_optimus_dsm(void) {}
diff --git a/drivers/gpu/drm/nouveau/nouveau_drm.c b/drivers/gpu/drm/nouveau/nouveau_drm.c
index 5e1336615cf6..14fe9b00ecca 100644
--- a/drivers/gpu/drm/nouveau/nouveau_drm.c
+++ b/drivers/gpu/drm/nouveau/nouveau_drm.c
@@ -872,6 +872,7 @@ static int nouveau_drm_probe(struct pci_dev *pdev,
 {
 	struct nvkm_device *device;
 	struct nouveau_drm *drm;
+	struct pci_dev *parent;
 	const struct drm_format_info *format;
 	int ret;
 
@@ -914,6 +915,13 @@ static int nouveau_drm_probe(struct pci_dev *pdev,
 	drm_client_setup(drm->dev, format);
 
 	quirk_broken_nv_runpm(pdev);
+
+	/* Keep D3cold disabled if the upstream bridge never enters D3 itself. */
+	parent = pci_upstream_bridge(pdev);
+	if (parent && !parent->bridge_d3)
+		pci_d3cold_disable(pdev);
+
+	nouveau_register_dsm_handler();
 	return 0;
 
 fail_pci:
@@ -1537,7 +1545,7 @@ nouveau_drm_init(void)
 	platform_driver_register(&nouveau_platform_driver);
 #endif
 
-	nouveau_register_dsm_handler();
+	nouveau_dsm_detect();
 	nouveau_backlight_ctor();
 
 #ifdef CONFIG_PCI

-- 
2.56.1


