Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61F4C606A689
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 05:31:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gahingwoo.com header.i=@gahingwoo.com header.a=rsa-sha256 header.s=fm3 header.b=QIT5Gw83;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aSIg81xO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BBFEA10E8F3;
	Tue, 22 Dec 2026 05:31:17 +0000 (UTC)
Received: from fout-a2-smtp.messagingengine.com
 (fout-a2-smtp.messagingengine.com [103.168.172.145])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BC11D10E443
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 05:31:05 +0000 (UTC)
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
 by mailfout.phl.internal (Postfix) with ESMTP id 13692EC02CB
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 00:31:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
 by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 00:31:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gahingwoo.com;
 h=cc:cc:content-transfer-encoding:content-type:date:date:from
 :from:in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to; s=fm3; t=1797917464; x=
 1798003864; bh=mdKlEacTFL4ahbM+nKAC64TC72q//upyKVKEAJg7nb8=; b=Q
 IT5Gw83dBUYfCqLHurZkMl/9lVmWfMDht0+lA6frvILtvwt2vvO36BwGJnT6ZaGZ
 Pg8RsU76k862RjzcTHoxmATbEqtBLqx63k4sPr7DwuLDQqahuJp4PuGpOKoJdX3L
 +jlu0ILdpkM+yuC2AZ7sTdwwVuDMPW9sMvn9Xui3GW6D+Jdr7NF+Od9kHVXjZ1Sj
 U1IzVHHv6WSBP9B1n6FGLGaGQcwaKNGoaQd9VnsPMjcv/NSEQGPVnil/mKvqxLtr
 9F2WtG2OjmGQTdfPMpEOTCiHGDfKXndVe1BWGXTvnVGfrIxIIlcO2aGjGkJZ9GPK
 IiZEYB9qFIpVHD5CVLVWg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
 messagingengine.com; h=cc:cc:content-transfer-encoding
 :content-type:date:date:feedback-id:feedback-id:from:from
 :in-reply-to:in-reply-to:message-id:mime-version:references
 :reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
 :x-me-sender:x-sasl-enc; s=fm1; t=1797917464; x=1798003864; bh=m
 dKlEacTFL4ahbM+nKAC64TC72q//upyKVKEAJg7nb8=; b=aSIg81xOwh4O+GeqN
 amIleACEnACZ9yv73Bys6cfr3gCFZ/RrWZo5CTeappRmxTI41R5Ov1xFztta9UKl
 VbaOmefx3CWVC2j06HEQMNAoJY88BhGmZZmbVtBKtXhhN81ZrFRg/3ihzSZKkqka
 lk4jeVUqQbpvi7ifAUWs6Qhmy6i1GE6vqKYctNe0gjldwHzNKNCZF8Z5kAQ68LhW
 Dl9CghhCnp8R4E1Ez700sh1RRngLNRKw64S3Sjv9SG2iNyxlbnonzLVXyStrafAP
 V3UXsOccMj3DFIOaTSW4qV4YquYQ6Z1OJo3LrtAJ5PmUIeUbcLiLITFlUa78YURQ
 UfDxA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=sign d=gahingwoo.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797917464; d=gahingwoo.com;
 mf=PGdhaGluZ0BnYWhpbmd3b28uY29tPg==;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+;
 s=fm3:rsa-sha256:Z8yQgvYJBxPDr/Yb5DbcP9JMZMGjCQVkejVGMxDOfdhfwfF
 i6BWo1AEyn6NT6aWFK7V9qlpqNvHh6h1gg7ovighaWjoBe8N+WleXDcXb7SVtS6v
 wB38WUbkVl7j/PXkR1uAA/QjPkxJOF0RG7fs2SJzfRfXrCDYTsFgARPk1ZqNNksF
 n7roDaB0+n9MSow2NYIUOVxRlRVLhSuuBf1/oIUytRnjUAUS7uBuq0Doti0INLEd
 tiX8hZH8riVq64lpxhI9acqUHLnF5G/1re5+6crPKups8JWh3GWabjzdHls2nU7j
 aTkcIk350VLuvVPIzvXKmTYkOl0yCKIalh9Tymg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
 repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
 action=mi-m=1; hc=11;
 hn=cc,content-transfer-encoding,date,feedback-id,from,
 in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1;
 h=sha256:c/y6iOivTaQi30wwxIJwWFH3YYXDh9UhqwiwQjKC/P4=:F8m7Cqg86WzhMlJm75qeVhXudJxmgHozpXSXLmIzSwA=;
X-ME-Sender: <xms:GAsqaz8rRkULb6X2ifEy5oCPTCWzXhyK6DytXEHr203EuSbrxoD8rw>
 <xme:GAsqa6HrP6gbUdlkRYmXln36OxEHaE9nBNOViaiP2aGbxzYBvKW7Z-NQaZAwbO3VB
 83VLjAhseihaaOWnjVGwjZ_3WKee3ql7GSRznYZL3D5cMwuGW-hmUb1>
X-ME-Received: <xmr:GAsqa8l6L4My81rDisBFMdpz6WbvFkdAZHuug0i0a5v-b_PsPwpEH1Zk9-9jXwuCZSKHLpz4ytioySRUJgFwfGYki5EGXKiWinyAr9yPlw>
X-ME-Proxy-Cause: dmFkZTGP/S1dmqS8m5Ccn/IYu6t1d27fS5HdL2yP7TrVUc3VkicIOzdJu/C19QZkA+/fpy
 Bk8d8Niw8j2oKurgvqMqWZvkqjDep0Xn50E6TMwoFxQaUvDjbEkKnsS+fPdkxM7WzhSkc4
 OlpTEp38GoQLl9V8D524u+P8xHZeh/yuJJeTSi7Q7BrYMS/oNa9QRw16dqafOugHGPEa6T
 CKLrEGBIVXKEHea1BoZZDHDvfZvG3o6FmGBuqPbcSxD4rJL0Msm6BI4AjP5yJnqhX66CaQ
 wfzXSPDPnUQYaRkv9zUmRbOo/DyXcC9Yq/m82QRVQQckUWarABcSICUNQjmv3M7kVfSbgd
 TqPV/auTM7pgDqS4G4q8KwAby2hBM/rFqCWS+6par78OnbHTVjVjMK88wsxj7+eJ4zAkWM
 tgIyFK+tn9sNfzYmvCzWCEX4Ac3MKkb3YC8GwuMM0MtDBJKkp1ZqIN1ItC9vFMmEZus/7H
 zGnD5Pg1HvreH5oCuNwwqyy0zQXTfCS3wsjo6M+3fcQ25BDmh1lOZ7KztGmchCc2h6vNei
 Cgn4WLtA25KEJxUMkA52gi89WS51JkwPXuxJwhbR4mX1xUQ8opbEdPMtb1PquRW8F/p47z
 ntX6vapPdRWbsQAmfrS9uKMfOCL/Ge8ch7M4z+FTOOvqqMoXnt/eX8HGOAPQ
X-ME-Proxy: <xmx:GAsqa5eYc1CzFbYwpvx8FQbxwhKG-JsDQPBfVzTJAV-OyygSRt-Tyg>
 <xmx:GAsqayA0vIgOSQgfCIdr9dKSPwzuFisI5yhZ__hH9n60855M_ABEuQ>
 <xmx:GAsqawy-nu6ulCVAeWZvvel-5eFg9Z8gttzz3AkQLQK6YzjCQjPyzA>
 <xmx:GAsqayhrTd0u8Krd7mooI1xHGsOua7Fv9QrgxJ0xBDR-ph5uYZcm7g>
 <xmx:GAsqa0pP267kRUt0v-BXRXRjs_feGSO7NYRKPgP4IFzCt4nvlDrskR3x>
Feedback-ID: i7a5e4b5f:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 00:30:56 -0500 (EST)
From: Jiaxing Hu <gahing@gahingwoo.com>
To: tomeu@tomeuvizoso.net, heiko@sntech.de, robh@kernel.org,
 krzk+dt@kernel.org, conor+dt@kernel.org, joro@8bytes.org, will@kernel.org,
 robin.murphy@arm.com, p.zabel@pengutronix.de, ogabbay@kernel.org,
 zhangqing@rock-chips.com
Cc: ddrake@baylibre.com, royalnet026@gmail.com, sidong.yang@furiosa.ai,
 ulf.hansson@oss.qualcomm.com, abel.vesa@oss.qualcomm.com,
 sebastian.reichel@collabora.com, chaoyi.chen@rock-chips.com,
 shawn.lin@rock-chips.com, finley.xiao@rock-chips.com,
 diederik@cknow-tech.com, alchark@flipper.net, leonard@lausen.nl,
 vlwwwwww@gmail.com, jeff.hugo@oss.qualcomm.com,
 dri-devel@lists.freedesktop.org, linux-rockchip@lists.infradead.org,
 iommu@lists.linux.dev, devicetree@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org
Subject: [PATCH v19 4/7] accel/rocket: add a GET_PARAM ioctl for the hardware
 version
Date: Tue, 22 Dec 2026 18:29:43 +1300
Message-ID: <d3a2aabafb4a921792878ef5aa6b5d2a4b350fde.1797916149.git.gahing@gahingwoo.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1797916149.git.gahing@gahingwoo.com>
References: <cover.1797916149.git.gahing@gahingwoo.com>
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add DRM_IOCTL_ROCKET_GET_PARAM so that userspace can tell which NPU it
runs on. DRM_ROCKET_PARAM_HW_VERSION returns an enum
drm_rocket_hw_version value, taken from the compatible's match data when
the first core probes. The PC_VERSION registers cannot be used: the
RK3568 reads 0 from them.

An unknown parameter or a non-zero reserved field returns -EINVAL.

Signed-off-by: Jiaxing Hu <gahing@gahingwoo.com>
Reviewed-by: Daniel Drake <ddrake@baylibre.com>
Tested-by: Sidong Yang <sidong.yang@furiosa.ai> # RK3588, ROCK 5B+
---
 drivers/accel/rocket/rocket_device.c |  4 ++-
 drivers/accel/rocket/rocket_device.h |  6 +++-
 drivers/accel/rocket/rocket_drv.c    | 31 +++++++++++++++++++--
 include/uapi/drm/rocket_accel.h      | 41 ++++++++++++++++++++++++++++
 4 files changed, 78 insertions(+), 4 deletions(-)

diff --git a/drivers/accel/rocket/rocket_device.c b/drivers/accel/rocket/rocket_device.c
index db137e2ec15e..3bceeb2cbedb 100644
--- a/drivers/accel/rocket/rocket_device.c
+++ b/drivers/accel/rocket/rocket_device.c
@@ -11,7 +11,8 @@
 #include "rocket_device.h"
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver)
+					 const struct drm_driver *rocket_drm_driver,
+					 u32 hw_version)
 {
 	struct device *dev = &pdev->dev;
 	struct device_node *core_node;
@@ -26,6 +27,7 @@ struct rocket_device *rocket_device_init(struct platform_device *pdev,
 
 	ddev = &rdev->ddev;
 	dev_set_drvdata(dev, rdev);
+	rdev->hw_version = hw_version;
 
 	for_each_compatible_node(core_node, NULL, "rockchip,rk3588-rknn-core")
 		if (of_device_is_available(core_node))
diff --git a/drivers/accel/rocket/rocket_device.h b/drivers/accel/rocket/rocket_device.h
index c62d56701069..40cabae538bc 100644
--- a/drivers/accel/rocket/rocket_device.h
+++ b/drivers/accel/rocket/rocket_device.h
@@ -20,10 +20,14 @@ struct rocket_device {
 	struct rocket_core *cores;
 	unsigned int num_cores;
 	unsigned int max_cores;
+
+	/* enum drm_rocket_hw_version of the NPU, the same for all cores */
+	u32 hw_version;
 };
 
 struct rocket_device *rocket_device_init(struct platform_device *pdev,
-					 const struct drm_driver *rocket_drm_driver);
+					 const struct drm_driver *rocket_drm_driver,
+					 u32 hw_version);
 void rocket_device_fini(struct rocket_device *rdev);
 #define to_rocket_device(drm_dev) \
 	((struct rocket_device *)(container_of((drm_dev), struct rocket_device, ddev)))
diff --git a/drivers/accel/rocket/rocket_drv.c b/drivers/accel/rocket/rocket_drv.c
index b72f4fbd8e29..897f919b6604 100644
--- a/drivers/accel/rocket/rocket_drv.c
+++ b/drivers/accel/rocket/rocket_drv.c
@@ -5,6 +5,7 @@
 #include <drm/drm_drv.h>
 #include <drm/drm_gem.h>
 #include <drm/drm_ioctl.h>
+#include <drm/drm_print.h>
 #include <drm/rocket_accel.h>
 #include <linux/clk.h>
 #include <linux/err.h>
@@ -12,6 +13,7 @@
 #include <linux/of.h>
 #include <linux/platform_device.h>
 #include <linux/pm_runtime.h>
+#include <linux/property.h>
 
 #include "rocket_device.h"
 #include "rocket_drv.h"
@@ -128,6 +130,26 @@ rocket_postclose(struct drm_device *dev, struct drm_file *file)
 	module_put(THIS_MODULE);
 }
 
+static int
+rocket_ioctl_get_param(struct drm_device *dev, void *data, struct drm_file *file)
+{
+	struct rocket_device *rdev = to_rocket_device(dev);
+	struct drm_rocket_get_param *args = data;
+
+	if (args->reserved != 0) {
+		drm_dbg(dev, "Reserved field in drm_rocket_get_param struct should be 0.\n");
+		return -EINVAL;
+	}
+
+	switch (args->param) {
+	case DRM_ROCKET_PARAM_HW_VERSION:
+		args->value = rdev->hw_version;
+		return 0;
+	default:
+		return -EINVAL;
+	}
+}
+
 static const struct drm_ioctl_desc rocket_drm_driver_ioctls[] = {
 #define ROCKET_IOCTL(n, func) \
 	DRM_IOCTL_DEF_DRV(ROCKET_##n, rocket_ioctl_##func, 0)
@@ -136,6 +158,7 @@ static const struct drm_ioctl_desc rocket_drm_driver_ioctls[] = {
 	ROCKET_IOCTL(SUBMIT, submit),
 	ROCKET_IOCTL(PREP_BO, prep_bo),
 	ROCKET_IOCTL(FINI_BO, fini_bo),
+	ROCKET_IOCTL(GET_PARAM, get_param),
 };
 
 DEFINE_DRM_ACCEL_FOPS(rocket_accel_driver_fops);
@@ -174,9 +197,13 @@ static int rocket_core_hw_index(struct device *dev)
 
 static int rocket_probe(struct platform_device *pdev)
 {
+	u32 hw_version = (uintptr_t)device_get_match_data(&pdev->dev);
 	int index = rocket_core_hw_index(&pdev->dev);
 	int ret;
 
+	if (!hw_version)
+		return -ENODEV;
+
 	if (index < 0)
 		return index;
 
@@ -185,7 +212,7 @@ static int rocket_probe(struct platform_device *pdev)
 		rdev_group = devres_open_group(&drm_dev->dev, NULL, GFP_KERNEL);
 		if (!rdev_group)
 			return -ENOMEM;
-		rdev = rocket_device_init(drm_dev, &rocket_drm_driver);
+		rdev = rocket_device_init(drm_dev, &rocket_drm_driver, hw_version);
 		if (IS_ERR(rdev)) {
 			int err = PTR_ERR(rdev);
 
@@ -243,7 +270,7 @@ static void rocket_remove(struct platform_device *pdev)
 }
 
 static const struct of_device_id dt_match[] = {
-	{ .compatible = "rockchip,rk3588-rknn-core" },
+	{ .compatible = "rockchip,rk3588-rknn-core", .data = (void *)DRM_ROCKET_HW_RK3588 },
 	{}
 };
 MODULE_DEVICE_TABLE(of, dt_match);
diff --git a/include/uapi/drm/rocket_accel.h b/include/uapi/drm/rocket_accel.h
index d0685e372b79..c9271e469231 100644
--- a/include/uapi/drm/rocket_accel.h
+++ b/include/uapi/drm/rocket_accel.h
@@ -15,11 +15,13 @@ extern "C" {
 #define DRM_ROCKET_SUBMIT			0x01
 #define DRM_ROCKET_PREP_BO			0x02
 #define DRM_ROCKET_FINI_BO			0x03
+#define DRM_ROCKET_GET_PARAM			0x04
 
 #define DRM_IOCTL_ROCKET_CREATE_BO		DRM_IOWR(DRM_COMMAND_BASE + DRM_ROCKET_CREATE_BO, struct drm_rocket_create_bo)
 #define DRM_IOCTL_ROCKET_SUBMIT			DRM_IOW(DRM_COMMAND_BASE + DRM_ROCKET_SUBMIT, struct drm_rocket_submit)
 #define DRM_IOCTL_ROCKET_PREP_BO		DRM_IOW(DRM_COMMAND_BASE + DRM_ROCKET_PREP_BO, struct drm_rocket_prep_bo)
 #define DRM_IOCTL_ROCKET_FINI_BO		DRM_IOW(DRM_COMMAND_BASE + DRM_ROCKET_FINI_BO, struct drm_rocket_fini_bo)
+#define DRM_IOCTL_ROCKET_GET_PARAM		DRM_IOWR(DRM_COMMAND_BASE + DRM_ROCKET_GET_PARAM, struct drm_rocket_get_param)
 
 /**
  * struct drm_rocket_create_bo - ioctl argument for creating Rocket BOs.
@@ -185,6 +187,45 @@ struct drm_rocket_submit {
 	__u64 reserved;
 };
 
+/**
+ * enum drm_rocket_param - parameters for DRM_IOCTL_ROCKET_GET_PARAM
+ * @DRM_ROCKET_PARAM_HW_VERSION: which NPU this is, as an
+ *	enum drm_rocket_hw_version value.
+ */
+enum drm_rocket_param {
+	DRM_ROCKET_PARAM_HW_VERSION = 0,
+};
+
+/**
+ * enum drm_rocket_hw_version - the NPU, for DRM_ROCKET_PARAM_HW_VERSION
+ * @DRM_ROCKET_HW_RK3588: the NPU of the RK3588.
+ *
+ * 0 is not used.
+ */
+enum drm_rocket_hw_version {
+	DRM_ROCKET_HW_RK3588 = 1,
+};
+
+/**
+ * struct drm_rocket_get_param - ioctl argument for querying a parameter.
+ */
+struct drm_rocket_get_param {
+	/**
+	 * @param: Input: an enum drm_rocket_param value.
+	 */
+	__u32 param;
+
+	/**
+	 * @reserved: Reserved, must be zero.
+	 */
+	__u32 reserved;
+
+	/**
+	 * @value: Output: the value of the parameter.
+	 */
+	__u64 value;
+};
+
 #if defined(__cplusplus)
 }
 #endif
-- 
2.43.0

