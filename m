Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CF8B6606A6AF
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 21:54:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=lyjBRhNP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D29311233A;
	Tue, 15 Dec 2026 21:54:26 +0000 (UTC)
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3977111232C
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 21:54:19 +0000 (UTC)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-8642772b78fso891346a34.1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:54:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797371658; x=1797976458;
 darn=lists.freedesktop.org; 
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
 b=lyjBRhNPTaKO+cpnNIySgKv6iPnFkCHE929OvT+nj7xNLwTn02/vH7xl1U6vNcD6gw
 JoPVMDMC2PTKZfAjjmcmjNlmQdYjyg/79xjlxqMsjSSFrhpfoBzoTQSgdkOsJfQz8sv3
 v9gT9pcjAR2JUWGU5xzBwh2c+FRKQIjxK6cSgHukqTs0WMy6e3uzO4dmi6vJSS7epPKG
 8cEY7UBljWdRVRUsiqxvDZSW8T428wVVQFfAvbO6ClnrLFDp1HctkGVj3THIzn0SIpCI
 gSQ9F6FeYp6O3F0QEccSC3YulKjgaISZFdBlECm7jqNOYFPUZgoDF01Cxp1grucNO926
 /HwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797371658; x=1797976458;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JSZJwTre9zhvr+H3v3DfAH1jc3Bte1uHm+4l5qZyB5s=;
 b=erl+LV3zPgNBqXpLH1Cp6FVW92tihGz1p5YbZu2hkk68vzZtFe/dESK0q9PaHY1kyw
 KMMVAHiRIhK1GFx8YOhg40CVrAg/eUHj5rSgu1CHyxnPZdOMI37OxQssHx5+lxkRT8LG
 UBS28svdsQS/GMP2vOck7bXyl7RNeJ5YB8UcdVTrwKkHa6+X1/9OpUNmcUP89HyJSw26
 1LP2yY7UoxWcBp1VZxklUCGZTjAMkwyq9sGfzo0dOHJwpzWaZb2PxhtzgC9GUfPGRlk4
 c5MRJ2Lwtbt83qIzaUzMN5MAt2Bkf+Fnqvv7/zz2wELNonGlrDCtkp7jQ9zDe8zT295c
 v+7Q==
X-Forwarded-Encrypted: i=1;
 AL+hErESixhkmUWTHb6GQCYgINmJUE7ehxCvMGQeNEvXjUubRy4+C9IFPjGT6OdvxT7lgwPnMtenZmmJdrs=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGWOtm1tCOD+Yh9NZJfD77M+oSDe2yVBHBMPSzOrOidIbjIOQyy
 bj3xPNDhYBWZpGFALfe4H2g7I7yRKQL3WxTRcxZTbpdB13njUXYKKnoKQXwnfSWtW4RLglu93kX
 6RZkR6J6dfohy0A==
X-Received: from ioty15.prod.google.com ([2002:a05:6602:172f:b0:9c7:7dbd:f35a])
 (user=dmatlack job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:616:b0:71f:b7e2:526c with SMTP id
 006d021491bc7-71ff347801dmr84612eaf.35.1797371658184; 
 Tue, 15 Dec 2026 13:54:18 -0800 (PST)
Date: Tue, 15 Dec 2026 21:53:54 +0000
In-Reply-To: <20261215215406.985352-1-dmatlack@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261215215406.985352-1-dmatlack@google.com>
X-Mailer: git-send-email 2.98.0.rc1.299.g237ac43ce3-goog
Message-ID: <20261215215406.985352-9-dmatlack@google.com>
Subject: [PATCH v3 08/20] PCI: Save PCI-X state in the saved config store
From: David Matlack <dmatlack@google.com>
To: amd-gfx@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org, 
 linux-scsi@vger.kernel.org, liveupdate@lists.linux.dev
Cc: Alexander Graf <graf@amazon.com>, Alex Deucher <alexander.deucher@amd.com>,
 Alex Williamson <alex@shazbot.org>, Bjorn Helgaas <bhelgaas@google.com>, 
 "=?UTF-8?q?Christian=20K=C3=B6nig?=" <christian.koenig@amd.com>,
 David Airlie <airlied@gmail.com>, David Matlack <dmatlack@google.com>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>,
 Jason Gunthorpe <jgg@nvidia.com>, 
 Jonathan Corbet <corbet@lwn.net>, Josh Hilke <jrhilke@google.com>,
 Kenneth Feng <kenneth.feng@amd.com>, 
 Lukas Wunner <lukas@wunner.de>, "Martin K. Petersen" <mkp@kernel.org>,
 Mike Rapoport <rppt@kernel.org>, "Oliver O'Halloran" <oohall@gmail.com>,
 Pasha Tatashin <pasha.tatashin@soleen.com>, 
 Pasha Tatashin <tatashin@kernel.org>, Pratyush Yadav <pratyush@kernel.org>, 
 Randy Dunlap <rdunlap@infradead.org>, Samiullah Khawaja <skhawaja@google.com>, 
 Shuah Khan <skhan@linuxfoundation.org>, Simona Vetter <simona@ffwll.ch>, 
 Sourabh Jain <sourabhjain@linux.ibm.com>, Vipin Sharma <vipinsh@google.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.5 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Save and restore the PCI-X Command register through the per-device saved
config store instead of a private pci_cap_saved_state buffer.

Reserve the register by its configuration space offset during device
setup, in pci_reserve_pcix_state(), so that the save and restore paths
no longer have to locate a buffer.

Make pci_save_pcix_state() void, so pci_save_state() no longer fails with
-ENOMEM when the PCI-X save buffer is missing. A failure to allocate the
store is reported once during device setup instead.

No other functional change intended.

Signed-off-by: David Matlack <dmatlack@google.com>
---
 drivers/pci/pci.c | 44 +++++++++++++++++---------------------------
 1 file changed, 17 insertions(+), 27 deletions(-)

diff --git a/drivers/pci/pci.c b/drivers/pci/pci.c
index 1b4028de81c1..c8884ce2d2f6 100644
--- a/drivers/pci/pci.c
+++ b/drivers/pci/pci.c
@@ -1945,40 +1945,37 @@ static void pcie_update_saved_devctl(struct pci_dev *dev, u16 clear, u16 set)
 	pci_saved_config_set_word(dev, pos, (devctl & ~clear) | set);
 }
 
-static int pci_save_pcix_state(struct pci_dev *dev)
+static void pci_save_pcix_state(struct pci_dev *dev)
 {
 	int pos;
-	struct pci_cap_saved_state *save_state;
 
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
 	if (!pos)
-		return 0;
+		return;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
-	if (!save_state) {
-		pci_err(dev, "buffer not found in %s\n", __func__);
-		return -ENOMEM;
-	}
+	pci_saved_config_save_word(dev, pos + PCI_X_CMD);
+}
 
-	pci_read_config_word(dev, pos + PCI_X_CMD,
-			     (u16 *)save_state->cap.data);
+static void pci_reserve_pcix_state(struct pci_dev *dev)
+{
+	int pos;
 
-	return 0;
+	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
+	if (!pos)
+		return;
+
+	pci_saved_config_reserve(dev, pos + PCI_X_CMD, sizeof(u16));
 }
 
 static void pci_restore_pcix_state(struct pci_dev *dev)
 {
-	int i = 0, pos;
-	struct pci_cap_saved_state *save_state;
-	u16 *cap;
+	int pos;
 
-	save_state = pci_find_saved_cap(dev, PCI_CAP_ID_PCIX);
 	pos = pci_find_capability(dev, PCI_CAP_ID_PCIX);
-	if (!save_state || !pos)
+	if (!pos)
 		return;
-	cap = (u16 *)&save_state->cap.data[0];
 
-	pci_write_config_word(dev, pos + PCI_X_CMD, cap[i++]);
+	pci_saved_config_restore_word(dev, pos + PCI_X_CMD);
 }
 
 /**
@@ -1998,11 +1995,7 @@ int pci_save_state(struct pci_dev *dev)
 	dev->state_saved = true;
 
 	pci_save_pcie_state(dev);
-
-	i = pci_save_pcix_state(dev);
-	if (i != 0)
-		return i;
-
+	pci_save_pcix_state(dev);
 	pci_save_dpc_state(dev);
 	pci_save_aer_state(dev);
 	pci_save_ptm_state(dev);
@@ -3789,10 +3782,7 @@ void pci_allocate_cap_save_buffers(struct pci_dev *dev)
 	int error;
 
 	pci_reserve_pcie_state(dev);
-
-	error = pci_add_cap_save_buffer(dev, PCI_CAP_ID_PCIX, sizeof(u16));
-	if (error)
-		pci_err(dev, "unable to preallocate PCI-X save buffer\n");
+	pci_reserve_pcix_state(dev);
 
 	error = pci_add_ext_cap_save_buffer(dev, PCI_EXT_CAP_ID_LTR,
 					    2 * sizeof(u16));
-- 
2.98.0.rc1.299.g237ac43ce3-goog

