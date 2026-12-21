Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0F47606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 05:45:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=VwbTvmHF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F422210E702;
	Mon, 21 Dec 2026 05:45:37 +0000 (UTC)
Received: from mail-oo2-f6.google.com (mail-oo2-f6.google.com [74.125.231.134])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CDF6110E702
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:45:31 +0000 (UTC)
Received: by mail-oo2-f6.google.com with SMTP id
 46e09a7af769-86656924352so286822a34.1
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 21:45:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797831931; x=1798436731; darn=lists.freedesktop.org;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
 b=VwbTvmHFchHQC56J/Gk1YgYlgollyS4w4k4ppfbQi+3ICSpUtDVf3jg8I9AUYo5Tih
 9g8hlMaIbUzFDiGlrghClAuDCF7dj0Ksi0n6F7WrqpGdyxyNY0xbfIjfr4WuyVqGSsio
 uGZVcgomv47rT6womerC1IiH2BHPk7o7rq0uVvrKQxDVhpP0HaaZJ3jDX4+QceiQZjpC
 3sNm3q3hI6Kte6lzk763/61vbcjFsKRvHvXOnB71/zeKjtJ5Pwe91djiqUJv4CFHHzxQ
 jrm2/ZBzRYRhA1GyXIkJtn3OqWsxQBW0zdzCUl22u6rP1o6BCTxZN7Ihe5gjYlBeSKAB
 tK6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797831931; x=1798436731;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=Jf42gm3tb38Lg5bsigCBtLWCD4/9Cw99mZti5gvnDsc=;
 b=1MOu3Naj5HUnCTudRXXPw+20XFwdzeCLoecIJS5pNPfiKKOTgFXFRp2W8T18WmangH
 WDWJVMWmVezo8HyOd5qv7VkBWN7PMvvROZmeERaCO6i1szKpPDF8EwnApG0Ky2nvhE9w
 OsofUJlmEh9FHtS8s7YOwPWHXwV1L9HnJjGUT/8JnjtQM6SjhNOkCtE9b2MYa8I+kmA1
 KqVqqc/+YGeeLhkJfbaxfCekT7WJ4w+XOaho4eYp6gAkWomtxqvSNiNMoOFMG4MBHLx4
 IL0dgURfcP1VGXUYWfn/xZEBhBqXlu9LYh2zoIxM+PdVl3m/FMf3LwrYyMUccrh3uj6O
 Rcfw==
X-Forwarded-Encrypted: i=1;
 AL+hErFW8BVyuMbr9etMfB/LL4xoEHWLmMrgo8OWsWTy/W+TH9da2S9RGWdoJPDC3V2xi6rJvSCNToi0zkc=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEzIBFPK4mPNRlVY5iL4n9BD4M/GG80iGgW8D+LKnLdJBqrx1WN
 sM58NHLJ+NtTfCL919pk0I2whxEPNORaOnC8NobgU5jiewPu91SSo20i
X-Gm-Gg: AZFdTZe4LyvKGNu2njVxS+gP7kXBlbkRZhezIcH+YqDrZUN07kbNL1XYFxYWaTH172m
 nzwYvfHgTjapmeZWYahzOrYL/dgcYC8aUMQAhcC7dT6/FujhPBmsedrllOXh0lRnDZ88k/DtYdo
 pYPe7HM37Y5NlLueFNodGSGnJFA4JZkK9VPDu2/z0UlooD3REuHWB3KcAeZTcg1X4KW/WnKM8Z9
 LWbQx1hiLpgbfY4Pe2wg7ZgvNTXfd3sj9asf90ZtsLTogaGxSegxwfRdsgGPDWyF9pDsRfnXozJ
 M3KEuO/Bo53i2f5R0zcTw8NyWbnPqy0fcwFbB8Kf1ZO6p9HjE5OKPXVWLny4aO7xZ5+SdFmJvVq
 Yedn1kZdiJTMJN5r7JRfeocxQ5nQpAgnBP+7Ebsp8Q41qOsCWpfTzkEJvFo/sryEh5CwOBh5po8
 hgWrEm8uorw70Kd1taMV/U2DKNjG4pAg71qDmUnKsME4Pdg5LE34xnsBFmbxlwF6sCjRrA17szN
 /qGBncsfgc0Tpe5IlWWQvBBLX24o9pDP6RT+2HzkwFJ2ZkFjpAmzSOw/+WM9peKn/WUvFwLjjKa
 n0q7R2yjYo1hkWEZNr4MYLAuF23mszTh4YJjJOoSdwydvYJ7L6BTx+vGyg==
X-Received: by 2002:a05:6830:230f:b0:862:c6cb:2e09 with SMTP id
 46e09a7af769-8664e8c5286mr4442397a34.13.1797831930882; 
 Sun, 20 Dec 2026 21:45:30 -0800 (PST)
Received: from [192.168.0.118] ([50.26.120.197])
 by smtp.gmail.com with ESMTPSA id
 46e09a7af769-866537172e9sm5729664a34.2.2026.12.20.21.45.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 20 Dec 2026 21:45:29 -0800 (PST)
From: Ryan Brue <ryanbrue.dev@gmail.com>
Date: Sun, 20 Dec 2026 23:45:24 -0600
Subject: [PATCH v3] PCI: Clear stale PME Status on AMD Phoenix Root Ports
 on resume
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261220-clear-root-pme-d3cold-v3-1-33c1e56f44af@gmail.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/43NQQqDMBBA0auEWTslk0Sbuuo9SheajBrQRqJIi
 3j3olDoptDtX7y/wsQp8ASlWCHxEqYQH1AKnQlwXfVoGYOHUoCSqiBFBbqeq4QpxhnHgdFrF3u
 PrrGXWrqc80JDJmBM3ITn4d7umYAuTHNMr2Oz0F4/4vmHuBASOt1YZWprtJHXdqhCf3JxgF1c1
 F+KQkJJVpKhmjyrb2Xbtjdbwp39AAEAAA==
X-Change-ID: 20261216-clear-root-pme-d3cold-cf89b0c5e563
To: Bjorn Helgaas <bhelgaas@google.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>
Cc: Priyank Rathod <rathodpriyank@google.com>, 
 Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>, 
 Lukas Wunner <lukas@wunner.de>, Mika Westerberg <westeri@kernel.org>, 
 Lyude Paul <lyude.paul@maintainer.cc>, 
 "Derek J. Clark" <derekjohn.clark@gmail.com>, 
 Mark Pearson <mpearson-lenovo@squebb.ca>, Timur Tabi <ttabi@nvidia.com>, 
 John Hubbard <jhubbard@nvidia.com>, linux-pci@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-acpi@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 nouveau@lists.freedesktop.org, stable@vger.kernel.org, 
 Ryan Brue <ryanbrue.dev@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797831927; l=4467;
 i=ryanbrue.dev@gmail.com; s=20261217; h=from:subject:message-id;
 bh=rpsvDLXtvCHiREMEd0ERhNzZogt+xCymVMmqpm2gK94=;
 b=wptK0eBZySVXSLfLAvV70m5Rx62ilCQyIfSkRmHHzXmpYN0GUAYjizG40ZTOe8KJQ7wo5o897
 iFYg+U9gPRjDlX0J+fodBa9RLMrbW6aebnjPoCBrWQUoj2Zv/kAp4dc
X-Developer-Key: i=ryanbrue.dev@gmail.com; a=ed25519;
 pk=lHwLMCz2WUWpOw8xFJojfw46M6Y4vlnANWryXC4RZFw=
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
X-Spam-Status: No, score=-21.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some Lenovo Legion and LOQ laptops, powering up the Nvidia GPU's Root
Port (AMD Phoenix GPP Bridge) from D3cold sets its PME Status, with the
port itself as the requester, and sometimes another such PME pending
behind it. No interrupt is raised, so nothing clears it. The next runtime
suspend then triggers a wakeup right away, and the GPU never stays in
D3cold again.

Add a resume quirk that clears these PMEs, waiting for pending ones, up to
a bound. PMEs from other devices are left to the PME driver.

Link: https://github.com/NVIDIA/open-gpu-kernel-modules/issues/905
Cc: stable@vger.kernel.org
Signed-off-by: Ryan Brue <ryanbrue.dev@gmail.com>
---
This replaces the broken-GPE quirk I sent as v4 [1]. The GPE isn't really
broken: it fires because the GPU's Root Port still has PME Status set from
powering up. I don't know why the port does this.

Tested on a Legion 16APH8 (RTX 4060 Mobile, Nvidia's open driver), on
v7.4-rc7:
- The GPU stays in D3cold after being woken, including across three
  s2idle suspends.
- Disabling the quirk brings the problem back.
- Clearing PME Status only once isn't enough when another PME is pending.
- HDMI hotplug wakes the GPU and it returns to D3cold (tested with v2).

The other models from v4 are untested and may use a different Root Port.
If yours is affected, please send "lspci -nn".

The quirk only clears PMEs the port signals for itself, and leaves others
to the PME driver. It doesn't take the PME driver's lock; at worst, a real
PME arriving during resume is delayed until the device resends it.

The investigation and patch were done with the help of an LLM. Tested-bys
from other Legion/LOQ owners are welcome.

[1] https://patch.msgid.link/20261110-broken-gpe-legion-v4-1-3668ce0c2efd@gmail.com
---
Changes in v3:
- Resume quirk for the AMD Phoenix Root Port instead of a PME driver
  change (Krishna)
- Clear only the port's own PMEs, waiting for pending ones, and leave the
  rest to the PME driver (Priyank, Sashiko)
- Link to v2: https://lore.kernel.org/r/20261217-clear-root-pme-d3cold-v2-1-0180141b1de2@gmail.com

Changes in v2:
- Clear PME Status directly instead of queueing the work item, which also
  avoids the suspend and pme_poll issues found by Sashiko (Priyank)
- Check conventional PCI devices below the port after clearing (Priyank)
- Link to v1: https://patch.msgid.link/20261217-clear-root-pme-d3cold-v1-1-c3f824b84340@gmail.com
---
 drivers/pci/quirks.c | 40 ++++++++++++++++++++++++++++++++++++++++
 1 file changed, 40 insertions(+)

diff --git a/drivers/pci/quirks.c b/drivers/pci/quirks.c
index 4a02fc80755d..909570597f74 100644
--- a/drivers/pci/quirks.c
+++ b/drivers/pci/quirks.c
@@ -6370,6 +6370,46 @@ static void pci_fixup_no_msi_no_pme(struct pci_dev *dev)
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400e, pci_fixup_no_msi_no_pme);
 DECLARE_PCI_FIXUP_FINAL(PCI_VENDOR_ID_PERICOM, 0x400f, pci_fixup_no_msi_no_pme);
 
+/*
+ * Device [1022:14ed]
+ * When powered up from D3cold, the Root Port sets PME Status with its own
+ * Requester ID, sometimes with another such PME pending, and without an
+ * interrupt.  Nothing clears it, so the next runtime suspend wakes the port
+ * right away.  Clear those PMEs on resume, and leave others to the PME driver.
+ */
+#define STALE_ROOT_PME_TRIES	16
+
+static void pci_fixup_stale_root_pme(struct pci_dev *dev)
+{
+	u32 rtsta;
+	int i;
+
+	if (pci_pcie_type(dev) != PCI_EXP_TYPE_ROOT_PORT)
+		return;
+
+	for (i = 0; ; i++) {
+		pcie_capability_read_dword(dev, PCI_EXP_RTSTA, &rtsta);
+		if (PCI_POSSIBLE_ERROR(rtsta) ||
+		    !(rtsta & (PCI_EXP_RTSTA_PME | PCI_EXP_RTSTA_PENDING)))
+			return;
+
+		if ((rtsta & PCI_EXP_RTSTA_PME) &&
+		    FIELD_GET(PCI_EXP_RTSTA_PME_RQ_ID, rtsta) != pci_dev_id(dev))
+			return;
+
+		if (i == STALE_ROOT_PME_TRIES)
+			break;
+
+		if (rtsta & PCI_EXP_RTSTA_PME)
+			pcie_clear_root_pme_status(dev);
+		else
+			usleep_range(10, 20);
+	}
+
+	pci_dbg(dev, "Gave up clearing stale PMEs (%#010x)\n", rtsta);
+}
+DECLARE_PCI_FIXUP_RESUME(PCI_VENDOR_ID_AMD, 0x14ed, pci_fixup_stale_root_pme);
+
 static void apex_pci_fixup_class(struct pci_dev *pdev)
 {
 	pdev->class = (PCI_CLASS_SYSTEM_OTHER << 8) | pdev->class;

---
base-commit: 87b69755cfd30f028f8f8822a7f1ea88036f7d88
change-id: 20261216-clear-root-pme-d3cold-cf89b0c5e563

Best regards,
-- 
Ryan Brue <ryanbrue.dev@gmail.com>

