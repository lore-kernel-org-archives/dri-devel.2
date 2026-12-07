Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3275F606A326
	for <dri-devel@archiver.kernel.org>; Mon,  7 Dec 2026 14:17:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Lude8d+n
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B99510F3C2;
	Mon,  7 Dec 2026 14:17:10 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E779310EABB
 for <dri-devel@lists.freedesktop.org>; Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id BB10F42AFE;
 Mon,  7 Dec 2026 14:17:03 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796653023;
 b=j6LWXMQomfeTDQxr6VjjtJmPwhXsVZvquq4f+0J+YaS0PTmYwIaaSKyKJCEuKXODIdLt
 NO8GMqa6O+F0ScT5BHeMMt084ionGjB2FeW+anN/P9pKLGiMduUyvKMM37oXJVMtNSp6b
 FUEYu7m0ZPvg6Kidu/oZWgFtZatemu98LTy5eXKAqyYrP/BdYE9DN6E+rz3rwzK9DKRar
 DjYmrY49FMRMUOhBifnaFiIWQFbwiQwTes2pAtgPLHA/CkETNXQ/m2EP/hE+4mD1s42nz
 A01aR0QOlj72ET59hySoWNMifLInQ9M80tkbdKJJ7wQyYR7ksoFYL8icnwRxRSkFvPA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796653023;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=z8v2ixCn/mYRkKX+Nq+Gah/XKc9TD6fWkmXa6eDCs0s=;
 b=U10AGLq5MeDpfbZBPqFGVb13Sd6gNnPy6OepqJEtOp0vsVX/KQJGN7Q3bMHvIMtKONGs
 OHUOHxABvhJRDI7mOZ4Z3TucTY04YZs7bOzz6NN3w2QXbz0c7HVtNdi+OzkGtNhgseGZQ
 KuJfDQwPxWkV7HWzEqZwOT8vPCE4jsmnz7yqQXpPx+ZYepEXLIaceJuXAFY0FiZI0c55x
 yf1rOJwjYC3vtb/vlzoyxjUp4XvMLpWrX6HF9I8Jin1A3JKQ+2aK1J9EkcsyvbnSRtoU9
 oX4cEr9LQkS2w0rQKqjzUg5+9E8IlEkQJ+RGoP7d9Qg7JurGY4gE3OKBx7e5bSf4nUg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id F3B031F0093B;
 Mon,  7 Dec 2026 14:17:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796653023;
 bh=z8v2ixCn/mYRkKX+Nq+Gah/XKc9TD6fWkmXa6eDCs0s=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=Lude8d+n5hFJRyrZ6ocZM+GSLrefWJjicM1FVLU/oKOETW7WUkitfr+62/S4fLvBH
 XhyEQARjHMNqFHFEQYJRrYcMOIliEcUoT5h02FaAPmfqAEM46dcbHPMLRP7Ismoxe4
 zRrK0PAHxniV0hlKq2ljzNpJnvfrCSYK9uBzIcwrU7kmIGAdouqyEeEMUp5nMbXy7k
 JltW3/KcYwCQ4g8CDfI3mS43MUhDrqoxLt7cTalmMQzcb9fcFvJ8D5NbZyzMxtRMMa
 oZ16oHYr+wZ02UO48584owbe0qm80C1aCW1UsE2hZyPJXvxGWDMnsiVu4Sginj7Fso
 ylVeoM54nyj0A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 8308A50D66;
 Mon,  7 Dec 2026 14:17:02 +0000 (UTC)
From: =?utf-8?q?Dawid_Wr=C3=B3bel_via_B4_Relay?=
 <devnull+me.dawidwrobel.com@kernel.org>
Subject: [PATCH v5 0/3] arm64: dts: qcom: add the Xiaomi Mi Pad 5 Pro 5G
Date: Mon, 07 Dec 2026 15:16:55 +0100
Message-Id: <20261207-sm8250-xiaomi-enuma-v5-0-6cac04b7cb58@dawidwrobel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/33NsU7DMBCA4Vexbs6hs2O750y8R9UhiS/UEkmQD
 WlRlXdH7UAHLNZ/+P4bFMlJCnTqBlm2VNK6QKdco2A898ubYIrQKTBkPB1awjKzcYTX1K9zQlm
 +5h6FDzyZkdjqFhoFH1mmdH2ox1Oj4JzK55q/H5NN3+v/3qaRUKKPPA0heM+vsb+keMnrIO8v4
 zrDXd3MU2KydckgYYiRLPtJa+fqUvuUAnFdapGQdOCxHabgbF+X7K+kDfm6ZJFQa8M2WImR5K+
 07/sPGFFlH5oBAAA=
X-Change-ID: 20260730-sm8250-xiaomi-enuma-e878f2c08413
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Jianhua Lu <lujianhua000@gmail.com>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Jessica Zhang <jesszhan0024@gmail.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>, 
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3594; i=me@dawidwrobel.com;
 h=from:subject:message-id;
 bh=tCb1thbejZFd3DjXOZMhMCsEzCXMMzolfA3kjIthsac=;
 b=owGbwMvMwCV2qrTGfeXVd28ZT6slMWSL7b+rxCu72u6GmFZ38O/5OcZMhdwpL6avmt86VezJD
 01z4Y9zO0pZGMS4GGTFFFn00oL2WAW//P7uxe9wmDmsTCBDGLg4BWAiL1QZ/ruUONz7ne+4dhvf
 MYnfV7dqPlmY+G3tjPLf+w1TqkQbyv8y/I++vybPfl1xUEblb/+7p+/usBTL/Lgl+8O9DPv13gL
 GH9kB
X-Developer-Key: i=me@dawidwrobel.com; a=openpgp;
 fpr=B64A778E0E64049A70C831C8B7B81FA12B282A92
X-Endpoint-Received: by B4 Relay for me@dawidwrobel.com/default with
 auth_id=901
X-Original-From: =?utf-8?q?Dawid_Wr=C3=B3bel?= <me@dawidwrobel.com>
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
Reply-To: me@dawidwrobel.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-24.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The Mi Pad 5 Pro 5G (enuma, 2021) is the modem-equipped variant of the
Mi Pad 5 Pro (elish). The two boards share a design, so this describes
enuma as sm8250-xiaomi-elish-common.dtsi plus the three things that
differ: the board ID the bootloader matches on, the panel compatible and
the WiFi board data variant.

Unlike elish, enuma shipped with a single display variant, so there is
one device tree rather than a per-panel pair. The vendor device trees
key the touch configuration to a display maker, and enuma declares a
single entry against elish's three:

  https://github.com/MiCode/kernel_devicetree/blob/elish-r-oss/qcom/enuma-sm8250.dtsi#L309
  https://github.com/MiCode/kernel_devicetree/blob/elish-r-oss/qcom/elish-sm8250.dtsi#L294

The panel itself is the same part elish uses: both trees pull in the
same dsi-panel-k81-42-02-0a-video.dtsi, so the new
xiaomi,enuma-csot-nt36523 compatible falls back to
xiaomi,elish-csot-nt36523, leaving room to handle any difference that
turns up later without requiring a device tree change.

The WiFi board data is already upstream in ath11k-firmware as
bus=pci,qmi-chip-id=0,qmi-board-id=255,variant=Xiaomi_Pad_5Pro_5G
(QCA6390 hw2.0 board-2.bin, commit 235d09a5e111).

Tested on the device: the panel and WiFi come up and perform as expected
under postmarketOS.

The fingerprint sensor, PCIe2/modem and touchscreen this board also
provides are left out here; they depend on bindings that are not
upstream yet and will follow separately.

Signed-off-by: Dawid Wróbel <me@dawidwrobel.com>
---
Changes in v5:
- Moved xiaomi,enuma into the elish board compatible enum, adapting to
  commit 2f7fbbe5931b ("dt-bindings: arm: qcom: Document Xiaomi elish
  panel variants") (Jianhua Lu); accepted compatibles are unchanged, so
  keeping Krzysztof's Ack
- Link to v4: https://lore.kernel.org/r/20261206-sm8250-xiaomi-enuma-v4-0-1128494edd0e@dawidwrobel.com

Changes in v4:
- Rebased onto the current qcom/for-next to resolve conflicts with the
  elish panel-variant binding; no functional changes.
- Picked up Dmitry's Reviewed-by on the device tree patch.
- Link to v3: https://lore.kernel.org/r/20260908-sm8250-xiaomi-enuma-v3-0-0198c3bf954a@dawidwrobel.com

Changes in v3:
- Picked up Konrad's Reviewed-by, given on the v1 patch.
- Follow convention and separate status = "okay" with a newline (Konrad
  Dybcio)
- Keep the copyright date range current (Konrad Dybcio)
- Link to v2: https://lore.kernel.org/r/20260804-sm8250-xiaomi-enuma-v2-0-9dd0486f1155@dawidwrobel.com

Changes in v2:
- Dropped the "label the WiFi node" patch, folded into device tree patch
  (Krzysztof Kozlowski)
- Link to v1: https://lore.kernel.org/r/20260730-sm8250-xiaomi-enuma-v1-0-ed6d8fb99668@dawidwrobel.com

---
Dawid Wróbel (3):
      dt-bindings: display: panel: novatek,nt36523: add the Mi Pad 5 Pro 5G panel
      dt-bindings: arm: qcom: add the Xiaomi Mi Pad 5 Pro 5G
      arm64: dts: qcom: sm8250: add device tree for the Xiaomi Mi Pad 5 Pro 5G

 Documentation/devicetree/bindings/arm/qcom.yaml    |  3 ++-
 .../bindings/display/panel/novatek,nt36523.yaml    |  4 ++++
 arch/arm64/boot/dts/qcom/Makefile                  |  1 +
 .../boot/dts/qcom/sm8250-xiaomi-elish-common.dtsi  |  2 +-
 arch/arm64/boot/dts/qcom/sm8250-xiaomi-enuma.dts   | 27 ++++++++++++++++++++++
 5 files changed, 35 insertions(+), 2 deletions(-)
---
base-commit: 1745cacf888d9be5893e00692bbca6259cc46fca
change-id: 20260730-sm8250-xiaomi-enuma-e878f2c08413

Best regards,
-- 
Dawid Wróbel <me@dawidwrobel.com>


