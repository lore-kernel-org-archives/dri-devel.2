Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85EF4606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 25 Dec 2026 09:33:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H9A7PhB/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 83BF110F1B5;
	Fri, 25 Dec 2026 09:33:29 +0000 (UTC)
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com
 [209.85.128.51])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4C82110E734
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 23:02:54 +0000 (UTC)
Received: by mail-wm1-f51.google.com with SMTP id
 5b1f17b1804b1-4bd88ecdb6cso21976405e9.0
 for <dri-devel@lists.freedesktop.org>; Wed, 23 Dec 2026 15:02:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798066973; x=1798671773; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EyzNci7QiGTkyQMuOfTWOROmerdadFiSK3n/QwRUB7k=;
 b=H9A7PhB/epVRSNA9XoiU1JEHwQeVcq/XXtbef/5MAei6kQ6+tJbjBBaRjId0KfEoDR
 GL0Ecve0GaG1hCmWfRyuKHfjWpx3HDI/G1arwAYiBm8RfxiU0JHylZcWcPHrfvwIx/3l
 IhWARsYNZgjwsaTCQMrxYOZ9V3Tvuf6o64E0VwGLHTYUmPhCwGIy7q/yFT93R4sJu72k
 QIbbstJ0reeCH4EHJX1XP4clYidnQaPdPeVsWFX/C2ExMKIqhXGOI3yDVpY4B4Fp40Sf
 IrTIr7jlIPVILWUZjwFaUXoQj/YAWd8pRZv5ZBPDCuIwouZAVvVDFVbj1KyN5AzK5lK5
 lCqA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798066973; x=1798671773;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=EyzNci7QiGTkyQMuOfTWOROmerdadFiSK3n/QwRUB7k=;
 b=nd0AonF2rDpGo0YIqS6t3gAUgQtUJUnsnP/yRW/iG13CSd7NUkxTF0iBEIDPlh/qAl
 yuIy06LrSi1dAJT+xHXl6YTDKtyIi24L8eJ7tYzQUNmoT4ZYfu/C+x9xLCR4GdZVZrS1
 6+vTKIVWgrx/9cFPkwxKtldSdwBcn+pDWPVEXj0TJvEeO9Aylj5u/3CiqaMHRolPLBAb
 jazulI1rUI2WZcv6a+AL+hWPZ2DYX7oGiLZcnQRL1qI2v5OcOGYNsWpVDlhqiJFhMkou
 9Ah1eICreFx/caKnBEV/CmxqL/gVtqQask+qmtT13P7FJ0NkZr0iq7N6X7gHSShxlqxL
 o9pg==
X-Forwarded-Encrypted: i=1;
 AL+hErH1TnSHA51R1emBNej3KIOWBnNIP7oUZ7WSMkpHhV969U18WkVJTX7Lm0nL838rdu9rTeKt6sdwl7I=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFUum2m1SlAyzBBr1XyuM2Q1HZikzVJGeiCBTb3B+XLbIXr164/
 2zyJpXtl4R35A2GHTCa1jRCa1IZeGe50WkpFpT3Pg9vSqezpe6T4+225
X-Gm-Gg: AZFdTZd4b/DZv+Du3xyVyYov1eD0gvx9pbC6NnJemInY4EoVlGfNdxw01NUivj7I5h2
 /rdXXgTp2rD94c77xENYgiIkr35xdSUjar43gMR5N4udjSzR+s5hME2BSe+zNYthb8PVL4O31k9
 Ro+xotb/meaXMZM7wupU/6rqG5PjINMPBDb9Ir7pKDCxF5eisU4Chxe8ddNdiF9w1K55cC2sWBp
 GSQmf76u39Qk1NPVujz2qXI6bHzAg9QRv6MxjZNqFCZkxxa0Gd37U/jQKnCAJe9hAXZCKyZK8Pz
 joBImU8v3VTZ/beUQgxgGvVgeAnlQOI01vXe/NBPaKjktxUb4jzund1X0de9uSOM6y8wzOC+cVk
 DNjLG5krzK980GF3us1M/r5H3ZO4E/F06aB4pm76Ox+h/M3GUboZxWeayiHEE6CxAMcQV9Dny0o
 6BX0yW9Lbq3/14gb2FO8NA6gXQrr/DWLZR9lZgHVRdHNYMulOy2+ooCDhz9Ma58/kjUABXcmCLH
 tEhQ+ZaDK8+WMFA5vk52BCtTI02Hd3Sd2cyfp0CE93Ywbx9IXSOPGOkHOdcofl9IGyYGiTghmWf
 8Gu6BLjhMAflDU98Gg9QQ+rUBwJrcKmiqV6G5M3t9YDprIFPOF6FRbRljcoQ/ELy4inionSUrbl
 S52llF1X4/yZFErn9oJI4LOnC43E7ZBfn4NEhJBlQRmJd7PvFcOLm5f3Pt0oXBTUgkOhhzuTIxQ
 7gkaxnSm7o2h025Lez1Ry2ilIaS+vaJnPyOTXXwbfYglE/L1jIFEXBh9AW3xZ7IVJNh+wE1LJFY
 Aq4lBJKdb9hfPaZWZi5Jluim8vga1k7wqCJ
X-Received: by 2002:a05:600c:c0c6:b0:4bd:d50c:4588 with SMTP id
 5b1f17b1804b1-4bdd50c4597mr85826235e9.28.1798066972573; 
 Wed, 23 Dec 2026 15:02:52 -0800 (PST)
Received: from [127.0.1.1] (156-17.hsh01.cust.lightningfibre.net.uk.
 [212.221.156.17]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae2e934bsm390836975e9.3.2026.12.23.15.02.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 23 Dec 2026 15:02:52 -0800 (PST)
From: Sheridan Hutchinson <sheridan.ph.hutchinson@gmail.com>
To: rodrigo.vivi@intel.com,
	uma.shankar@intel.com
Cc: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 dri-devel@lists.freedesktop.org, ville.syrjala@linux.intel.com
Subject: [RFC PATCH] drm/i915/dp: Use an exact link M/N for the dotclock
Date: Wed, 23 Dec 2026 23:02:51 +0000
Message-ID: <20261223230251.259-1-sheridan.ph.hutchinson@gmail.com>
X-Mailer: git-send-email 2.47.3
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Fri, 25 Dec 2026 09:33:16 +0000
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The dotclock of a DP output is the link symbol clock times link M/N. N is
fixed at 0x80000 and M is rounded down, which leaves the dotclock up to
several ppm off, depending on the mode and the link rate. The modes with a
1000/1001 refresh rate also have their clock rounded to 1 kHz beforehand,
e.g. 74176 kHz instead of 74175.824 kHz.

The clock that times HDA audio does not have that error, so audio and
video drift apart for as long as a stream plays. Measured on Tiger Lake
with a Parade PS185 DP to HDMI converter, with PIPE_FRMTMSTMP and the HDA
wall clock counter both read against the TSC:

  mode                  dotclock error  audio after 2 hours
  1920x1080 23.976 Hz   +1.64 ppm       12 ms behind video
  3840x2160 23.976 Hz   -1.14 ppm        8 ms ahead of video
  1920x1080 50 Hz       -1.38 ppm       10 ms ahead of video

The error of the audio clock was 0.01 ppm or less. The drift was first
seen, and matches, in a media player that logs its A/V sync.

Use the largest N up to 0x80000 for which M/N is exact, and derive the
1000/1001 rates from the CTA-861 clock that they come from. Keep the fixed
N where there is no such value. With this the error is within 0.01 ppm in
all three modes above.

The driver announces synchronous clock mode in the MSA, where the sink is
to take M/N as sent. Not all of them cope with every value, though:

 - The Analogix 7737 converter fails at HBR2 with an N above 0x80000, see
   commit 9a86cda07af2 ("drm/i915/dp: reduce link M/N parameters"). N never
   gets larger than that here.
 - That commit changed M/N for all sinks and regressed some, see commit
   b31e85eda38c ("drm/i915: Detect USB-C specific dongles before reducing M
   and N"). Sinks with DP_DPCD_QUIRK_CONSTANT_N keep the fixed N.
 - An LG eDP panel goes black with any other N, see commit e884818cc0ed
   ("drm: add LG eDP panel to quirk database"). eDP keeps the fixed N. That
   also keeps M/N as the BIOS programs it, for fastboot.

FDI, MST and 128b/132b links are not changed either.

intel_dotclock_calculate() rounds up to make up for the truncated M. Round
to the closest kHz when N is not the fixed one, so that the clock of the
mode is still what gets read back.

The problem was tracked down, and the patch and this message were written
and tested, with the help of an AI assistant (Claude by Anthropic).

Signed-off-by: Sheridan Hutchinson <sheridan.ph.hutchinson@gmail.com>
---

Notes:
    This is an RFC because N was fixed on purpose, in commit c46af5621adc
    ("drm/i915: Use a fixed N value always"), and I can only test with one
    converter. Would you take something like this, or is it better limited
    further, e.g. to branch devices with an HDMI port or to modes with audio?
    
    Known downside: an external output that the BIOS has lit up now has a
    different M/N than the driver computes, so taking it over needs a full
    modeset instead of a fastset.
    
    Tested on a NUC 11 (i5-1145G7, PS185) with 7.4-rc4 plus the patches of the
    LibreELEC based distribution that it runs. The code of this patch was the
    same there. Build tested on drm-tip, i915 on x86_64 and i386, xe on
    x86_64. A test in userspace that runs these functions over 18 TV modes and
    9 link rates finds M/N exact in all of them.

 drivers/gpu/drm/i915/display/intel_display.c | 12 ++++-
 drivers/gpu/drm/i915/display/intel_display.h |  4 ++
 drivers/gpu/drm/i915/display/intel_dp.c      | 47 ++++++++++++++++++++
 3 files changed, 62 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 2c61f4277..72d8bb7e9 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -2639,7 +2639,7 @@ void intel_display_compute_link_m_n(u32 *link_m, u32 *link_n,
 {
 	compute_m_n(link_m, link_n,
 		    pixel_clock, link_symbol_clock,
-		    0x80000);
+		    INTEL_LINK_N);
 }
 
 void
@@ -4290,6 +4290,16 @@ int intel_dotclock_calculate(int link_freq,
 	if (!m_n->link_n)
 		return 0;
 
+	/*
+	 * With INTEL_LINK_N, which the BIOS uses too, link M was rounded
+	 * down, so round up here. Any other N should be one from
+	 * intel_dp_compute_exact_link_m_n(). Only the 1000/1001 rates then
+	 * have a fraction, which the mode rounds to the closest kHz.
+	 */
+	if (m_n->link_n != INTEL_LINK_N)
+		return DIV_ROUND_CLOSEST_ULL(mul_u32_u32(m_n->link_m, link_freq * 10),
+					     m_n->link_n * intel_dp_link_symbol_size(link_freq));
+
 	return DIV_ROUND_UP_ULL(mul_u32_u32(m_n->link_m, link_freq * 10),
 				m_n->link_n * intel_dp_link_symbol_size(link_freq));
 }
diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
index fbba7b9b4..d5164ef3e 100644
--- a/drivers/gpu/drm/i915/display/intel_display.h
+++ b/drivers/gpu/drm/i915/display/intel_display.h
@@ -517,6 +517,10 @@ bool assert_port_valid(struct intel_display *display, enum port port);
 
 bool intel_scanout_needs_vtd_wa(struct intel_display *display);
 int intel_crtc_num_joined_pipes(const struct intel_crtc_state *crtc_state);
+
+/* Link N of all DP outputs, unless intel_dp_compute_exact_link_m_n() finds a better one. */
+#define INTEL_LINK_N	0x80000
+
 void intel_display_compute_link_m_n(u32 *link_m, u32 *link_n,
 				    int pixel_clock, int link_symbol_clock);
 bool intel_display_can_bypass_m_n_limit(struct intel_display *display,
diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index a4c70a813..80e5cb6a1 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -26,6 +26,7 @@
  */
 
 #include <linux/export.h>
+#include <linux/gcd.h>
 #include <linux/i2c.h>
 #include <linux/iopoll.h>
 #include <linux/log2.h>
@@ -3566,6 +3567,49 @@ static bool intel_dp_has_audio(struct intel_encoder *encoder,
 		return intel_conn_state->force_audio == HDMI_AUDIO_ON;
 }
 
+/*
+ * INTEL_LINK_N with a truncated M leaves the dotclock several ppm off, while
+ * the audio sample clock is exact. Audio and video then drift apart for as
+ * long as the stream plays. Find an M/N that gives the exact dotclock instead.
+ */
+static void intel_dp_compute_exact_link_m_n(struct intel_dp *intel_dp,
+					    int pixel_clock, int link_symbol_clock,
+					    struct intel_link_m_n *m_n)
+{
+	u32 m = pixel_clock, n = link_symbol_clock;
+	u32 clock, div;
+
+	/*
+	 * eDP panels gain nothing from this, should keep the M/N of the BIOS
+	 * for fastboot, and at least one goes black with any other N.
+	 */
+	if (intel_dp_is_edp(intel_dp) ||
+	    drm_dp_has_quirk(&intel_dp->desc, DP_DPCD_QUIRK_CONSTANT_N))
+		return;
+
+	/*
+	 * The mode has the dotclocks of the 1000/1001 rates rounded to 1 kHz.
+	 * Start from the CTA-861 dotclock that they derive from.
+	 */
+	clock = DIV_ROUND_CLOSEST_ULL(mul_u32_u32(pixel_clock, 1001), 1000);
+	if (clock % 74250 == 0 && clock <= U32_MAX / 1000 &&
+	    DIV_ROUND_CLOSEST(clock * 1000, 1001) == pixel_clock) {
+		m = clock * 1000;
+		n = link_symbol_clock * 1001;
+	}
+
+	div = gcd(m, n);
+	m /= div;
+	n /= div;
+
+	/* Some converters fail with a larger N. */
+	if (n > INTEL_LINK_N)
+		return;
+
+	m_n->link_m = m * (INTEL_LINK_N / n);
+	m_n->link_n = n * (INTEL_LINK_N / n);
+}
+
 static int
 intel_dp_compute_output_format(struct intel_atomic_state *state,
 			       struct intel_encoder *encoder,
@@ -3871,6 +3915,9 @@ intel_dp_compute_config(struct intel_atomic_state *state,
 				       pipe_config->port_clock,
 				       intel_dp_bw_fec_overhead(pipe_config->fec_enable),
 				       &pipe_config->dp_m_n);
+		intel_dp_compute_exact_link_m_n(intel_dp, adjusted_mode->crtc_clock,
+						intel_dp_link_symbol_clock(pipe_config->port_clock),
+						&pipe_config->dp_m_n);
 
 		intel_dp_check_m_n_ratio(pipe_config, &pipe_config->dp_m_n);
 	}

base-commit: 0b89fc9f83f8fadce1bf8f4211239ef280d39a68
-- 
2.47.3

