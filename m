Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4AC5606A31D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 10:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EempI6R6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A2FD10E00E;
	Sat, 12 Dec 2026 10:58:12 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7321010E00E
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 10:58:05 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D45361375;
 Sat, 12 Dec 2026 10:58:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797073084;
 b=jK+M3MNqPQHXVB0YuIFqe+BpfufM1EasZxf/AWljjRZ69vLIAkRyl9/7tRuASIloK5lH
 gjiFs4QWMFYdKy1LcKYTxeUkRgqRK8DorLIzIuzhnGHNd+7RDhfOGF67ijijAsifx5BjF
 AkelnqbiZnK2B3GKskFigO3HfvsLYl3FdgFzQswS9ciYLqU83BEJ4Kl6jDvUclZfQBNlX
 soM8gfGhholLstaQ70EpSsYaACIobEWX6xBRGS5QTGACogju/5ALKcGvICXY5MSlQYXux
 AtmUdxDb7+nDomHlSGYZNBnbLVSoK+Zu29SyjGkQN3jaZkuT6bPucPRI8gg7hiNHeoQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797073084;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=tadbhCN6HgHH425Jp75t6c9V9slXifplCZymiFp31mQ=;
 b=1gf/Ckr4YqVLuQPLrzgdR6s5joDlmQGj+9cZkU+pIWtd9NRILBwfQfOJk8G5BuNdhN5F
 43Ksd4JWolvTSh9SnSrrs6zCYLCZhS6XeGwsbDi7wWKJ3rVUFyEPcqYNGATk9rd7pvaoj
 USKCCERJCGB8ZsaJthwbQG/YHeyffCPo8GV5qwPn0iznRMWuNmE1Q2Y2Rj7CFb+HXcLyF
 XaCr7rQqxe+Y21UIWIJo6E8b/JF1f7qHi1FZOdYmhEmfB4B/bDryp/JGA6L4hCOhj5Cae
 t//B0QuW6/4NAdN77XNiy82ZAgh7KOGoap9nkCmTCBcUoWzZXbDzoHOy0O1vVXQru1w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id B254F1F01562;
 Sat, 12 Dec 2026 10:58:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797073084;
 bh=tadbhCN6HgHH425Jp75t6c9V9slXifplCZymiFp31mQ=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=EempI6R61hFmHQrRPcAO0q5ZjOPzs7rJxsuL1lwIOsjofa1y/ttYdFzQdDAJZGkQN
 CUShrjDZX03Rw3EI5MuXgyV2U97qMSviCY7Uqs74tqPH3Artx7qPH6pmjYA527n68v
 iNyv4TX4S9CHtKdJjBlfITMXeeYorI2CRz8pkFUXsrreehiG0IAG+hI56CdAxcBnl3
 eW0vK4VYQJzuqQswq3j1a+UAws14mH5DnA0YAZ7t+8ZDXT5rECf2rrPvnAZ/loNWey
 yuYuI4ThWl60RH6CeL2KaFqFQFHWIMPJ9pccm53bTsivF985FM7vqhNiP7klMJw7DU
 o4gv26fDzYsuw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 1394852E08;
 Sat, 12 Dec 2026 10:58:03 +0000 (UTC)
From: Suyuan Wang via B4 Relay <devnull+shyckless.gmail.com@kernel.org>
Date: Sat, 12 Dec 2026 10:58:02 +0000
Subject: [PATCH] drm/tegra: output: Enable HPD interrupt only after CEC
 setup succeeded
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261212-tegra-output-v1-1-9d460925d7b1@gmail.com>
X-B4-Tracking: v=1; b=H4sIALkoHWsC/yXMOw6AIBAA0auYrSUBVAqvYiwUFl0LNHyMieHuo
 pavmLkhoCcM0Fc3eDwp0O4KRF2BXie3ICNTDJJLJaSQLOLiJ7aneKTIbKu7RhvOrVFQksOjpev
 bDePvkOYNdXwfkPMDF+2dpnAAAAA=
X-Change-ID: 20261212-tegra-output-f4c53cd00fd6
To: airlied@gmail.com, tzimmermann@suse.de, mripard@kernel.org, 
 maarten.lankhorst@linux.intel.com, thierry.reding@kernel.org, 
 jonathanh@nvidia.com, mperttunen@nvidia.com, simona@ffwll.ch
Cc: dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org, 
 linux-tegra@vger.kernel.org
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797073082; l=2163;
 i=shyckless@gmail.com; s=default; h=from:subject:message-id;
 bh=Vx3ls4UmUpVgHYO9dmlT+v7NTGX+Dzb2owAqbBDiAQU=;
 b=BMLR1mtNdXfv7cP7DspC9LXqUJ2T1D2Wl3zyHllkV3y9Y/Uo+FzKhccV/x55LiZMK6B6w8qQZ
 FbXXWMsnq8VBe51hkLU61qss4sm8RUoEZ80RbGvyUguEuOgY9OEz94+
X-Developer-Key: i=shyckless@gmail.com; a=ed25519;
 pk=pMtccVGiWES3bV+7YBFuBclkvq2n2HBHQ5azaBrK2lY=
X-Endpoint-Received: by B4 Relay for shyckless@gmail.com/default with
 auth_id=1498
X-Original-From: Suyuan Wang <shyckless@gmail.com>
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
Reply-To: shyckless@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Suyuan Wang <stevewong@hust.edu.cn>

tegra_output_init() enables the hotplug interrupt first and then
registers the CEC notifier for HDMI outputs:

	if (output->hpd_gpio)
		enable_irq(output->hpd_irq);
	...
		output->cec = cec_notifier_conn_register(output->dev, NULL,
							 &conn_info);
		if (!output->cec)
			return -ENOMEM;

If the CEC notifier can't be registered, the function fails but leaves
the interrupt enabled. The callers (hdmi, sor) just return the error and
don't call tegra_output_exit(), so the enable_irq() is never balanced.
The hotplug handler can then run although the init failed, and the next
bind does a second enable_irq() on an already enabled interrupt.

Enable the interrupt only after the CEC notifier has been registered.

Found with a static analysis tool and checked by hand.

Fixes: 004e822a6faa ("drm/tegra: Use cec_notifier_conn_(un)register()")
Co-developed-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Kaixuan Li <kaixuan.li@ntu.edu.sg>
Signed-off-by: Suyuan Wang <stevewong@hust.edu.cn>
---
Compile tested on arm64 (W=1). I don't have the hardware.
---
 drivers/gpu/drm/tegra/output.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/tegra/output.c b/drivers/gpu/drm/tegra/output.c
index eebf0ec0eea0..450a222a63e6 100644
--- a/drivers/gpu/drm/tegra/output.c
+++ b/drivers/gpu/drm/tegra/output.c
@@ -225,13 +225,6 @@ int tegra_output_init(struct drm_device *drm, struct tegra_output *output)
 {
 	int connector_type;
 
-	/*
-	 * The connector is now registered and ready to receive hotplug events
-	 * so the hotplug interrupt can be enabled.
-	 */
-	if (output->hpd_gpio)
-		enable_irq(output->hpd_irq);
-
 	connector_type = output->connector.connector_type;
 	/*
 	 * Create a CEC notifier for HDMI connector.
@@ -247,6 +240,13 @@ int tegra_output_init(struct drm_device *drm, struct tegra_output *output)
 			return -ENOMEM;
 	}
 
+	/*
+	 * The connector is now registered and ready to receive hotplug events
+	 * so the hotplug interrupt can be enabled.
+	 */
+	if (output->hpd_gpio)
+		enable_irq(output->hpd_irq);
+
 	return 0;
 }
 




