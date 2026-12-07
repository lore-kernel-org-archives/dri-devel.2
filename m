Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12467606A31D
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 12:14:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=C0HQJizk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6F52B10E4C0;
	Mon,  7 Dec 2026 12:14:11 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D35F110E4C0;
 Mon,  7 Dec 2026 12:14:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 8B37F44115;
 Mon,  7 Dec 2026 12:14:05 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796645645;
 b=tEu4t7ekt2g5LmLrMHtJki9g4zIOfDHxx1ZJUhyd7LOJhDjCl6k4xz7R06CNr/PyQqwJ
 UD/pa4lz704epwAxlXm3B8xoPs79a3LYO+hWGhKZzQfZZQX2O9QFjOA7vjFbV7L0lRY5R
 S6+J5BHekdj5hkvacGtk4yGL6h495Gix+wVXaHRKjnvYyrZzHDoH4DAz3ItloSR/IxDKd
 6eefb5wvdKc9EZp/U3Fc3jfkgk/o88zJ0rwF8TtHF4xo3pcdPSzJCTfSLsPWc7eg4/7QJ
 Tg645BMqfjBROeQdastfUEN9/znR8PtQwSpZathNMnYjOblhUXUoWL6H2MLTFXL7L5g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796645645;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=QhieLhxLXNdBOtZHWuMLpXhuspf1w7sUpkQ/ItBqH3w=;
 b=S4E7tAaSGCXgqdrFN+joRtg6Rea0P0EZEmL4DlPSWbEl489taAwO2VNXBPKtslWV5yVV
 004kDwI63ABpPVVnoHG08xWdowg1fzhpYwP1SDMfCigG1rkKgGP51tXtYL2jVGuq+PAIW
 hC8fF+oNg11mcfabS9BxFsKOnVjPcSdCTbEtmdIbppA+Z7gb1iDy1D2N8+Gbf1CylbdeG
 hJSGFXLfNRR8yeYXd6DLj+uOplfy9evP9rTOY7kCwWt+7xT3VefoorjpGCqurIjWT2j4O
 hkJf5cdyE7gYZrAIzQRZOYJCdi+rbaDrdhy89Ri5L4lYVbzMtKyIbJtQeHHKwDyj6nQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id CD0851F00936;
 Mon,  7 Dec 2026 12:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796645645;
 bh=QhieLhxLXNdBOtZHWuMLpXhuspf1w7sUpkQ/ItBqH3w=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=C0HQJizkC7joYXkbUYsV0hRiaZjHbszh5zeaCrCGOm9LrfZXOabLGcIa7iVz5ULE6
 xQE0WC7pgJXIYg1JbsRFLJBdw2/NMf23ucGwR5qAWL8abn0im9rZmIWSfiwqOgv0fi
 Exv1CwTn4kmG08obI7geR1+OubBe6fNcM8phfqU4whbUXzfWTZZn3A1KOHnWmmYZIz
 unq+dCLn6M4cqEg5opWN5b4+B5peSn9UhkE3tfjNPh6q5vjGOpMCzZVonrP6zDThkm
 CM3vb96byc/MGkHhS7mMBSwMAt728f6DrWyv6cfbKYyDPSAxuCwyjuVhYKeNUsgsKj
 Ncs6W1SEKG7Og==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 2467E50C7F;
 Mon,  7 Dec 2026 12:14:04 +0000 (UTC)
From: Jakub Ludera via B4 Relay <devnull+jakub_ludera.tuta.io@kernel.org>
Date: Mon, 07 Dec 2026 02:05:59 +0100
Subject: [PATCH] drm/nouveau/hwmon: propagate error codes from sensor readbacks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261207-hwmon-propagate-errors-v1-1-8b66429176fb@tuta.io>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQ6CQAxA4auQrm0yVMGEqxAX41ChJs5MWn5MC
 Hd31OW3eG8HYxU26KodlFcxSbGgPlUQJh9HRhmKgRy1NbkrTtsrRcyash/9zMiqSQ2HpqHzxTs
 K3EKJs/JD3r9xf/vblvuTw/y9wXF8ADxcEHl6AAAA
X-Change-ID: 20261207-hwmon-propagate-errors-d55234a02ce6
To: Lyude Paul <lyude@redhat.com>, Danilo Krummrich <dakr@kernel.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>
Cc: dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org, Jakub Ludera <jakub_ludera@tuta.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796605559; l=4170;
 i=jakub_ludera@tuta.io; s=20261205; h=from:subject:message-id;
 bh=2tazkLFLp/3849iMqLOTqi8Hb5VPOyWzwFmBt1c3P5A=;
 b=Leu19WMZ0Mefsqzb3gM2kAfMX2GW5Nf6cAq6xX9I+1Z1zA1y+evXHHY/X+pjUnq//Vv3BCTDA
 6eFojzAteORAPa5KgWke0f/d4nILyES/TMHoU69DEIOmTBaaC/1U+pQ
X-Developer-Key: i=jakub_ludera@tuta.io; a=ed25519;
 pk=PUqucmFLe292OYjR65M4jI5TnRJKljObf0+4MHb+N7c=
X-Endpoint-Received: by B4 Relay for jakub_ludera@tuta.io/20261205 with
 auth_id=1760
X-Original-From: Jakub Ludera <jakub_ludera@tuta.io>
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
Reply-To: jakub_ludera@tuta.io
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DATE_IN_PAST_06_12,
	DKIMWL_WL_HIGH,DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Jakub Ludera <jakub_ludera@tuta.io>

The nvkm sensor readback helpers (nvkm_therm_temp_get(),
nvkm_therm_fan_sense(), nvkm_volt_get(), therm->fan_get(), and
nvkm_iccsense_read_all()) all return negative errno values on failure.

Currently, nouveau_temp_read() and nouveau_in_read() store the negative
error code directly into *val while still returning 0, and the fan,
PWM, and power read callbacks assign the negative return value to *val
without checking for errors. As a result, userspace receives bogus
negative sensor readings instead of a proper sysfs read error.

Check for negative return values across all sensor input readbacks and
propagate the error code directly to the hwmon core.

Signed-off-by: Jakub Ludera <jakub_ludera@tuta.io>
---
 drivers/gpu/drm/nouveau/nouveau_hwmon.c | 26 +++++++++++++++++++++-----
 1 file changed, 21 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nouveau_hwmon.c b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
index 726397ab035d..a3787939c3f0 100644
--- a/drivers/gpu/drm/nouveau/nouveau_hwmon.c
+++ b/drivers/gpu/drm/nouveau/nouveau_hwmon.c
@@ -378,7 +378,9 @@ nouveau_temp_read(struct device *dev, u32 attr, int channel, long *val)
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
 		ret = nvkm_therm_temp_get(therm);
-		*val = ret < 0 ? ret : (ret * 1000);
+		if (ret < 0)
+			return ret;
+		*val = ret * 1000;
 		break;
 	case hwmon_temp_max:
 		*val = therm->attr_get(therm, NVKM_THERM_ATTR_THRS_DOWN_CLK)
@@ -417,6 +419,7 @@ nouveau_fan_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int ret;
 
 	if (!therm)
 		return -EOPNOTSUPP;
@@ -425,7 +428,10 @@ nouveau_fan_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_fan_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = nvkm_therm_fan_sense(therm);
+		ret = nvkm_therm_fan_sense(therm);
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -450,7 +456,9 @@ nouveau_in_read(struct device *dev, u32 attr, int channel, long *val)
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
 		ret = nvkm_volt_get(volt);
-		*val = ret < 0 ? ret : (ret / 1000);
+		if (ret < 0)
+			return ret;
+		*val = ret / 1000;
 		break;
 	case hwmon_in_min:
 		*val = volt->min_uv > 0 ? (volt->min_uv / 1000) : -ENODEV;
@@ -471,6 +479,7 @@ nouveau_pwm_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_therm *therm = nvxx_therm(drm);
+	int ret;
 
 	if (!therm || !therm->attr_get || !therm->fan_get)
 		return -EOPNOTSUPP;
@@ -482,7 +491,10 @@ nouveau_pwm_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_pwm_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = therm->fan_get(therm);
+		ret = therm->fan_get(therm);
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	default:
 		return -EOPNOTSUPP;
@@ -497,6 +509,7 @@ nouveau_power_read(struct device *dev, u32 attr, int channel, long *val)
 	struct drm_device *drm_dev = dev_get_drvdata(dev);
 	struct nouveau_drm *drm = nouveau_drm(drm_dev);
 	struct nvkm_iccsense *iccsense = nvxx_iccsense(drm);
+	int ret;
 
 	if (!iccsense)
 		return -EOPNOTSUPP;
@@ -505,7 +518,10 @@ nouveau_power_read(struct device *dev, u32 attr, int channel, long *val)
 	case hwmon_power_input:
 		if (drm_dev->switch_power_state != DRM_SWITCH_POWER_ON)
 			return -EINVAL;
-		*val = nvkm_iccsense_read_all(iccsense);
+		ret = nvkm_iccsense_read_all(iccsense);
+		if (ret < 0)
+			return ret;
+		*val = ret;
 		break;
 	case hwmon_power_max:
 		*val = iccsense->power_w_max;

---
base-commit: b5a1ab58fb6535064d79c26f3d53936e88769339
change-id: 20261207-hwmon-propagate-errors-d55234a02ce6

Best regards,
--  
Jakub Ludera <jakub_ludera@tuta.io>


