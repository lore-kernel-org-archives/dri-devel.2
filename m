Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EE94606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 17:24:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0639010F8B1;
	Mon, 14 Dec 2026 17:24:51 +0000 (UTC)
Received: from r502br.hmservers.net (r502br.hmservers.net [189.113.11.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90A6610E085;
 Mon, 14 Dec 2026 06:01:03 +0000 (UTC)
Received: from [177.10.225.7] (port=9530 helo=DellNote)
 by r502br.hmservers.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
 (Exim 4.100.3) (envelope-from <gustavo.c.assis@deverity.com.br>)
 id 1xcxxO-00000005mYR-3C7v; Mon, 14 Dec 2026 01:46:39 -0300
From: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
To: Lyude Paul <lyude@redhat.com>,
	Danilo Krummrich <dakr@kernel.org>
Cc: nouveau@lists.freedesktop.org, dri-devel@lists.freedesktop.org,
 Gustavo Camillo <gustavo.c.assis@deverity.com.br>,
 Gustavo Camillo <guto00741@yahoo.com.br>
Subject: [RFC PATCH 1/2] drm/nouveau/volt/gk104: add opt-in GPIO VID quirk for
 PWM-flagged tables
Date: Mon, 14 Dec 2026 01:45:09 -0300
Message-ID: <20261214044510.30328-2-gustavo.c.assis@deverity.com.br>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
References: <20261214044510.30328-1-gustavo.c.assis@deverity.com.br>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-AntiAbuse: This header was added to track abuse,
 please include it with any abuse report
X-AntiAbuse: Primary Hostname - r502br.hmservers.net
X-AntiAbuse: Original Domain - lists.freedesktop.org
X-AntiAbuse: Originator/Caller UID/GID - [47 12] / [47 12]
X-AntiAbuse: Sender Address Domain - deverity.com.br
X-Get-Message-Sender-Via: r502br.hmservers.net: authenticated_id:
 gustavo.c.assis@deverity.com.br
X-Authenticated-Sender: r502br.hmservers.net: gustavo.c.assis@deverity.com.br
X-Source: 
X-Source-Args: 
X-Source-Dir: 
X-Mailman-Approved-At: Mon, 14 Dec 2026 17:23:40 +0000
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On a Dell Precision M4700 with a Quadro K1000M (GK107, 10de:0ffc,
subsystem 1028:153e, VBIOS 80.07.52.00.19), the voltage table (v0x50)
has the PWM flag set (header byte 4 = 0x01), but the GPIO table has no
VID_PWM (0x81) entry. It has three VID GPIOs instead (lines 11, 5 and
6), and the voltage table header carries a vidmask of 0x07.

gk104_volt_new() therefore falls back to gk104_volt_gpio. But
nvkm_volt_parse_bios() has already taken the PWM branch, so vid_nr is 0
and max_uv is 312500. nvkm_cstate_new() then rejects every cstate, and
nvkm_volt_set() returns -EINVAL. Every pstate change fails with
"volt: couldn't set 887500uv ... -22", and the core stays at 405 MHz.

The 8 voltage table entries encode the VID in bits 30:23. Bits 15:8 hold
a byte that, read in 12.5 mV units, gives 837.5..925 mV. That range
lines up with the pstate voltages derived from the vmap table (837.5,
887.5 and 918.75 mV). I could not confirm this scale from any
documentation, so the patch only adds an opt-in quirk:

  nouveau.config=NvVoltGpioQuirk=<max VID>

builds the VID list from the voltage table and skips VIDs outside the
vidmask or above <max VID>. Without the option, behaviour is unchanged.

Tested on the machine above with kernel 7.4.0-rc5:
 - NvVoltGpioQuirk=0: hwmon in0 reads 837 mV and pstate 07 can be set.
 - NvVoltGpioQuirk=7: pstate 0f is set without errors and in0 reads
   925 mV. The core runs at 645 MHz (585 MHz below 60 C with the next
   patch) and memory at 1800 MHz. glxgears is 2.45x faster than at the
   boot clocks. A combined 90 s GL + Vulkan load peaked at 56 C with no
   errors.
 - Offscreen FP32 ALU throughput scales 1.445x between pstates 07 and
   0f, which matches the core clock ratio of 585/405 = 1.444.

The BAR0 GPIO registers for the three VID lines read 0x00002000 at boot
(output enabled, value 0), and 0x20340/0x20344 show that the PWM block
is not driving anything. Both are consistent with GPIO VID control.

This patch was developed with an AI coding assistant (Claude Opus 5.5
by Anthropic). In an interactive debugging session it decoded the VBIOS
tables, wrote the code and drafted this description. I reviewed the
result and ran all of the tests above on my hardware.

Signed-off-by: Gustavo Camillo <guto00741@yahoo.com.br>
Signed-off-by: Gustavo Camillo <gustavo.c.assis@deverity.com.br>
---
 .../gpu/drm/nouveau/nvkm/subdev/volt/gk104.c  | 76 ++++++++++++++++++-
 1 file changed, 73 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c b/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c
index 7bc264f..2dfb656 100644
--- a/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c
+++ b/drivers/gpu/drm/nouveau/nvkm/subdev/volt/gk104.c
@@ -28,6 +28,7 @@
 #include <subdev/bios.h>
 #include <subdev/bios/volt.h>
 #include <subdev/fuse.h>
+#include <core/option.h>
 
 #define gk104_volt(p) container_of((p), struct gk104_volt, base)
 struct gk104_volt {
@@ -94,6 +95,67 @@ gk104_volt_pwm = {
 	.speedo_read = gk104_volt_speedo_read,
 };
 
+/*
+ * EXPERIMENTAL, opt-in with nouveau.config=NvVoltGpioQuirk=<max VID>.
+ *
+ * Some boards (seen on a Quadro K1000M in a Dell Precision M4700, VBIOS
+ * 80.07.52.00.19) flag the v0x50 voltage table as PWM (byte 0x04 bit 0) but
+ * have no VID_PWM GPIO.  Their regulator is driven by plain VID GPIOs
+ * (vidmask in byte 0x06).  The entries carry the VID code in bits 30:23 like
+ * the regular v0x50 GPIO layout, but the voltage does not decode as uV in
+ * bits 20:0.  Hypothesis: voltage in 12.5mV units in bits 15:8.
+ *
+ * VIDs above <max VID> are not added, so they are never driven.
+ */
+static int
+gk104_volt_gpio_quirk(struct nvkm_volt *volt, long max_vid)
+{
+	struct nvkm_subdev *subdev = &volt->subdev;
+	struct nvkm_bios *bios = subdev->device->bios;
+	u8 ver, hdr, cnt, len, vidmask;
+	u32 data, entry, uv;
+	int i, vid;
+
+	data = nvbios_volt_table(bios, &ver, &hdr, &cnt, &len);
+	if (!data || ver != 0x50 || len < 4)
+		return -ENODEV;
+
+	vidmask = nvbios_rd08(bios, data + 0x06);
+	if (!vidmask)
+		return -ENODEV;
+
+	volt->vid_nr = 0;
+	volt->min_uv = U32_MAX;
+	volt->max_uv = 0;
+
+	for (i = 0; i < cnt && volt->vid_nr < ARRAY_SIZE(volt->vid); i++) {
+		entry = nvbios_rd32(bios, data + hdr + i * len);
+		vid = (entry >> 23) & 0xff;
+		uv = ((entry >> 8) & 0xff) * 12500;
+
+		if (vid & ~vidmask)
+			continue;
+		if (vid > max_vid) {
+			nvkm_info(subdev, "gpio quirk: VID %d (%duv) above limit, skipped\n",
+				  vid, uv);
+			continue;
+		}
+
+		volt->vid[volt->vid_nr].vid = vid;
+		volt->vid[volt->vid_nr].uv = uv;
+		volt->vid_nr++;
+		volt->min_uv = min(volt->min_uv, uv);
+		volt->max_uv = max(volt->max_uv, uv);
+		nvkm_info(subdev, "gpio quirk: VID %d = %duv\n", vid, uv);
+	}
+
+	if (!volt->vid_nr)
+		return -ENODEV;
+
+	volt->vid_mask = vidmask;
+	return 0;
+}
+
 int
 gk104_volt_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 	       struct nvkm_volt **pvolt)
@@ -124,9 +186,17 @@ gk104_volt_new(struct nvkm_device *device, enum nvkm_subdev_type type, int inst,
 	 * did not find the right GPIO for it.
 	 */
 	if (bios.type == NVBIOS_VOLT_PWM && volt_func != &gk104_volt_pwm) {
-		nvkm_error(&volt->base.subdev,
-			   "Type mismatch between the voltage table type and "
-			   "the GPIO table. Fallback to GPIO mode.\n");
+		long max_vid = nvkm_longopt(device->cfgopt, "NvVoltGpioQuirk", -1);
+
+		if (max_vid >= 0 && !gk104_volt_gpio_quirk(&volt->base, max_vid)) {
+			nvkm_warn(&volt->base.subdev,
+				  "PWM voltage table without VID_PWM GPIO: using EXPERIMENTAL GPIO VID quirk (max VID %ld, %duv..%duv)\n",
+				  max_vid,
+				  volt->base.min_uv, volt->base.max_uv);
+		} else {
+			nvkm_error(&volt->base.subdev,
+				   "Type mismatch between the voltage table type and the GPIO table. Fallback to GPIO mode.\n");
+		}
 	}
 
 	if (volt_func == &gk104_volt_gpio) {
-- 
2.56.1

