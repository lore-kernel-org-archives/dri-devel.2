Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F065607EE2D
	for <dri-devel@archiver.kernel.org>; Sun, 13 Dec 2026 08:35:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=R4aTUxZC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32C9F10E2B1;
	Sun, 13 Dec 2026 08:34:58 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A7DA10E13B
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 08:34:52 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id E6CF9450BE;
 Sun, 13 Dec 2026 08:34:51 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797150891;
 b=3nxawJhBvreFJ/6ppgPUy35e1cEB4e1KBYtaujemwNGOvF/3RFeYrQGIbz/KScRCJVnB
 xRFJTa0kJT9DqAzVGno9lTwdQAlVZ+TIfOj2O02trshGQmAMdUJGwPA7gaTLNyHlMQOP+
 t6ISTRAkPIhLmVQDtjAuaHEGoTCM1Zxh1V4hw/kOcLxTyq18JxnNVJ25iO6U/aZ1CxmMo
 ockzZPzbKOU7j7+AVz2q01HmSeQiED+7+QNsPqG5HQu2L8yIKzr3v/WGRR6NYOwfKJ2e3
 yfuE0+lIWGW9TxCBm2EMOJFdPkFZ7WOo50X2E9AWXt2NNJCt3P49XRN4lZDE0GH3vaQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797150891;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=fheySRET3ctYKQFVOYZVepGTfxLoh/AVPd8NZOdd2aY=;
 b=tfDYGhDD0KTUrQlFS9r9PIBAF4DIeYHSad5JE1PtsUKHMc6Ivff+F8hNbsKWT7+FqsyW
 LntBDHgf0r4kCAhXpARqxuqV6PjUMyRDDvKerz20CfOyXqFa4ilXRIEkHKqnc/GamxZS2
 WJg4HznimiOek+KTD+NvphO7XmdtCV0eUKs6YaydYYteg1zo8gQ2KfB0X42Rs9fMbmtC9
 Y6I6QL4RlHmr2teusvlU0+3EJsgKh4CTqceGyThGplgPNNWSOLA/+hasffWsH1PUZC1u7
 HH7o+FerUcul0+p1MMDeklXwqUJb+muXKfSd9yAcig4iiHAuxaEkk/un5JTLL7SwCww==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 6FE241F01D76;
 Sun, 13 Dec 2026 08:34:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797150891;
 bh=fheySRET3ctYKQFVOYZVepGTfxLoh/AVPd8NZOdd2aY=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=R4aTUxZCJgYZ+ov6nDiy1mECXn6OLbZ18691malUYT4GxtuAiqWwjmQ9IDEFw4CAl
 MPH4ydGQlYin8qefVqFRmNBrIMAfWtoyGmqbc45GkwgADaKksLmtznpmIfHkjXT6hK
 AMXT+USALmWjn1LPWhRrIJD5286NzmRR/AIKvUQ0ZtPPTLLihBDeChWtKqxqOByN8u
 zzYy5EjXxlX4/0+ucU0PAogJs5WCDqkdwwG4IAIodpbom52D3RdGfZbI26thQVO2zB
 Eu4TUY6ZENt/QI6IyGpfVxFARy7+Y38OoDSvvJw/OoocnjX7ae5w8uGMHHwwJ0bkF/
 Iqaps8DtOgp4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id AABB353317;
 Sun, 13 Dec 2026 08:34:39 +0000 (UTC)
From: Venkat Yadlapati via B4 Relay
 <devnull+venkat.yadlapati.yahoo.com@kernel.org>
Subject: [PATCH 0/6] Add the MediaTek MT6983 GPU
Date: Sun, 13 Dec 2026 14:04:37 +0530
Message-Id: <20261213-aries-gpu-v1-0-dce6149d3a96@yahoo.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMTQqAIBBA4avErBPUqLCrRIt+RpsWJpoRRHdPa
 /nB490Q0BMG6IobPJ4UaLcJoixgXkdrkNGSDJLLRkhRsTHnzLjIlKok11zXbcsh9c6jput79cP
 vEKcN5yMP4HleOFBriG0AAAA=
X-Change-ID: 20261213-aries-gpu-99320f0f5770
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Alice Ryhl <aliceryhl@google.com>, 
 Boris Brezillon <boris.brezillon@collabora.com>, 
 Steven Price <steven.price@arm.com>, Liviu Dudau <liviu.dudau@arm.com>, 
 Akash Goel <akash.goel@arm.com>, Karunika Choo <karunika.choo@arm.com>, 
 Lukas Zapolskas <lukas.zapolskas@arm.com>, 
 Chris Diamand <chris.diamand@arm.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Matthias Brugger <matthias.bgg@gmail.com>, 
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>, 
 Jassi Brar <jassisinghbrar@gmail.com>, 
 Nicolas Frattaroli <nicolas.frattaroli@collabora.com>, 
 Ulf Hansson <ulfh@kernel.org>
Cc: dri-devel@lists.freedesktop.org, rust-for-linux@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org, 
 linux-pm@vger.kernel.org, phone-devel@vger.kernel.org, 
 Venkat Yadlapati <venkat.yadlapati@yahoo.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797150878; l=1454;
 i=venkat.yadlapati@yahoo.com; s=20261023; h=from:subject:message-id;
 bh=PUHcVSQcxX9YxNJ4PBmfIcXFTbGNpx353TjKhoKZRgQ=;
 b=LxHtJE2nUwGGZFhSMasmqrlYolzMnxko0VIC/7ABYPNNXmlIY2eiYxA+7GxjAgOtwiJ8+EFae
 I+DIrS1oZ65AkVH2w6twzjM65mQI9Okq8/bCGrhiKeCIWdXnMAWUtRs
X-Developer-Key: i=venkat.yadlapati@yahoo.com; a=ed25519;
 pk=e8KStCtEMvUP1Se/riB/KVnDAQFEVR2Dw2PcuA8/eME=
X-Endpoint-Received: by B4 Relay for venkat.yadlapati@yahoo.com/20261023
 with auth_id=1303
X-Original-From: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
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
Reply-To: venkat.yadlapati@yahoo.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-19.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,FORGED_MSGID_YAHOO,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Mali-G710 of the MediaTek MT6983 (Dimensity 9000) to the
mtk-mfg power domain and GPUEB mailbox drivers. The MT6983 runs an older
GPUEB firmware with another IPI ABI and shared memory layout, which is
moved into the variant data first.

Tested with panthor on the OnePlus Pad (Mesa needs the G710 id).

I used an LLM-based coding assistant to help write and split these
patches. I reviewed every change and tested them on the OnePlus Pad.

Signed-off-by: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
---
Venkat Yadlapati (6):
      dt-bindings: gpu: mali-valhall-csf: Add MT6983
      dt-bindings: mailbox: mediatek,mt8196-gpueb-mbox: Add MT6983
      dt-bindings: power: mediatek,mt8196-gpufreq: Add MT6983
      mailbox: mtk-gpueb: Add MT6983
      pmdomain: mediatek: mtk-mfg: Move the firmware ABI to the variant
      pmdomain: mediatek: mtk-mfg: Add MT6983

 .../bindings/gpu/arm,mali-valhall-csf.yaml         |   5 +-
 .../mailbox/mediatek,mt8196-gpueb-mbox.yaml        |  15 +-
 .../bindings/power/mediatek,mt8196-gpufreq.yaml    |  84 ++++--
 drivers/mailbox/mtk-gpueb-mailbox.c                |  26 +-
 drivers/pmdomain/mediatek/mtk-mfg-pmdomain.c       | 322 +++++++++++++++++++--
 5 files changed, 409 insertions(+), 43 deletions(-)
---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261213-aries-gpu-99320f0f5770

Best regards,
--  
Venkat Yadlapati <venkat.yadlapati@yahoo.com>


