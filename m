Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3ACF606A335
	for <dri-devel@archiver.kernel.org>; Tue, 29 Dec 2026 17:46:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kEaT54yQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E23010EBC3;
	Tue, 29 Dec 2026 17:46:54 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6646810F355
 for <dri-devel@lists.freedesktop.org>; Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 1E8AF43CA1;
 Tue, 29 Dec 2026 17:46:48 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1798566408;
 b=Kg3IrQE0pO3qA5vQZ4P9q2LZePbfeSx0Mpf15NImqFLeRf6KnjbuKymD/P6JoErvKrvJ
 kpOxGKmOw9BF0SNZq3r4cnZd3V+eUarrkyDiJODUCiSSGwtcwO6ILtzPxTwJ39VhYI35z
 itlpd/3UhGumbCe0p6S18nb0hOs0nAkeK3gRKNzQ2C83fBBGf035FbDNd1cOTqHx4L0fE
 J5b5Hmf63L8O82cvksOHlDfqWC5kYv19hYOwlYzWc/AdF+Vjmdz6E+ov+Xwau5OO94FJg
 4kkUbqsaYukCw1yTWS0Jc271YEfwGnrWuyWq90Nckt/ifJnWxfR7lKfJYkLljIFAG1w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1798566408;
 h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=HvJZYpb7KzAUFIDv+yqpdaNbCRZKLJfDuc//IQURtDQ=;
 b=gpKPYSilZMFtdJFsDghH8Uv2iMNvO71dXINYMAcr7hmFZ7PSsTNaPhOV0ryPVngWtkBh
 zCjEbruixdfEU3nDP8Xzq1tCMHsSBxyfWXpXNmcMifjotk2A2/3l6TL3vXWJlYgd+/olz
 6qQedOMtF0glQra5A/9yKke8O9GJyjf15zNhHQmZo0xTnXBQCPsU8RR8WZC0+Dp0ZDA52
 VbZ9xGCcGJZ94YEWdb2qbJsLpvYZw+1j+ELaWGHtDqjJ2Gr8wynAWKPi/ohntXySHAUqs
 XITeEZkQWG3sWZYthwptNNLnYaGg6OLWB4nJTNrNZS0oGAlQzqN7MABPDRkd6AZwg7A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 564E31F000D9;
 Tue, 29 Dec 2026 17:46:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798566407;
 bh=HvJZYpb7KzAUFIDv+yqpdaNbCRZKLJfDuc//IQURtDQ=;
 h=From:Subject:Date:To:Cc:Reply-To;
 b=kEaT54yQL4c8lef36Rxf7i3gkG4444ELzcOvdIwI8kPpc6XPEm//JR5YFtFijbzsy
 Q3SQmt0qVKyiFp6t4rIdZtddm/HbuMzLoMQ8wa9lM24WzsVwuZtTHZDH+usVKVubZQ
 6nqFhYFYI/Fivrhwuw4hZJtjaP9ZQRRndk39xl4zubmLsMTMZk7f5reWNOvEdwNS6S
 abuKGYYvFrmeVIQpcUMsnwUZtw189506ZiYhKp3Barw3pWuE5LSV0/5EXXIbrPpQA5
 24a3+lzIzYoqlsTfGoAOo2sq7Ai8QdP4bqlpx9ddoYdLTY8atxeLnUAh1EaZ6Dbqcn
 jkVuLkW6kPLWw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id ABBA95882D;
 Tue, 29 Dec 2026 17:46:46 +0000 (UTC)
From: Brad Fitzpatrick via B4 Relay <devnull+brad.danga.com@kernel.org>
Subject: [PATCH v4 0/3] drm/rockchip: vop2 endpoint ids and NanoPi R3S HDMI
Date: Tue, 29 Dec 2026 17:46:46 +0000
Message-Id: <20261229-bradfitz-vop2-endpoint-interface-id-v4-0-6810e8ddb453@danga.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAbyM2sC/53OTW7CMBAF4Ksgr+vKM0mw1RX3QCz8My5GIo7sY
 NFGuTs2bFBX0MUsnvT0vVlYphQos6/NwhKVkEMca+g/Nswe9fhNPLiaGQrcAqLkJmnnw/zLS5y
 Q0+imGMaZ16PktW19LkD1Do2Sg5SsSlMiH673lf3hkfPFnMjOjW6NY8hzTD/3Nwq03nuLBbjgp
 DwOggA8yJ2rz+tPG8+sLRb8h4nVHIwgZbyWFuCv2T2b6jWzq6YEUFL3RnRb9Wyu63oDdnpvTZA
 BAAA=
X-Change-ID: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577
To: devicetree@vger.kernel.org, Sandy Huang <hjc@rock-chips.com>, 
 =?utf-8?q?Heiko_St=C3=BCbner?= <heiko@sntech.de>, 
 Andy Yan <andyshrk@163.com>, Chaoyi Chen <chaoyi.chen@rock-chips.com>, 
 Damon Ding <damon.ding@rock-chips.com>, David Airlie <airlied@gmail.com>, 
 Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Shawn Lin <shawn.lin@rock-chips.com>, dri-devel@lists.freedesktop.org, 
 linux-rockchip@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 Brad Fitzpatrick <brad@danga.com>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798566406; l=2955;
 i=brad@danga.com; s=20261011; h=from:subject:message-id;
 bh=+F2qwopjLEBEuu5ubDJ6gfvF8Dnvpq7cVwa/64oam10=;
 b=pwBPobZVKQ8Ko1M+4YBnHO5n7v9ULRCLFkuaqbe6qNWhBMPi4K/vm35MnvwH7fOsISvQ/ESMt
 n7Ieqlh/bEpAiqkKHtEvSLRK0ipj3nTmIy1mCT/FYkYMTEoo4i+DWrF
X-Developer-Key: i=brad@danga.com; a=ed25519;
 pk=RL25YdOUenVJzQaiZDrw/Aqu9ZEwUQBon30yMHGsIKY=
X-Endpoint-Received: by B4 Relay for brad@danga.com/20261011 with auth_id=2018
X-Original-From: Brad Fitzpatrick <brad@danga.com>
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
Reply-To: brad@danga.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Two related pieces from bringing up HDMI on a NanoPi R3S (RK3566),
whose board dts ships the port disabled with no endpoints.

Patch 1 makes the vop2 binding require the output interface id on
video port endpoints, so an accidentally miswritten zero reg fails
dtbs_check at build time. (Which is what bit me while trying to write
an overlay until I wrote patch 2 in the series, leading to mysterious
port mux timeouts that look like a VOP2 timing bug.)

Patch 2 adds a new NanoPi R3S-LTS board dts, because the
original R3S has no HDMI port at all: only the LTS revision does,
per FriendlyELEC's own revision comparison. The shared dts is left
untouched. HDMI video and audio from the LTS wiring are verified on
hardware.

To: devicetree@vger.kernel.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>
To: Sandy Huang <hjc@rock-chips.com>
To: Heiko Stübner <heiko@sntech.de>
To: Andy Yan <andyshrk@163.com>
To: Chaoyi Chen <chaoyi.chen@rock-chips.com>
To: Damon Ding <damon.ding@rock-chips.com>
To: David Airlie <airlied@gmail.com>
To: Simona Vetter <simona@ffwll.ch>
To: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
To: Maxime Ripard <mripard@kernel.org>
To: Thomas Zimmermann <tzimmermann@suse.de>
To: Rob Herring <robh@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: devicetree@vger.kernel.org
Cc: dri-devel@lists.freedesktop.org
Cc: linux-rockchip@lists.infradead.org
Cc: linux-arm-kernel@lists.infradead.org
Cc: Shawn Lin <shawn.lin@rock-chips.com>
Changes in v2:
- Reworked the NanoPi R3S HDMI patch into a new NanoPi R3S-LTS board
  dts, after review pointed out that the original R3S has no HDMI
  port: only the LTS revision does, per FriendlyELEC's own revision
  comparison. The shared rk3566-nanopi-r3s dts is now untouched.
- Added a rockchip.yaml compatible entry for the LTS board.

Changes in v3:
- Dropped the verbose explanation of incorrect endpoint reg values
  from the vop2 binding description, per review.

Changes in v4:
- Restored the Signed-off-by dropped from patch 1 during the v3
  rework.
- Carried Krzysztof's Acked-by for the rockchip.yaml patch.

Signed-off-by: Brad Fitzpatrick <brad@danga.com>
---
Brad Fitzpatrick (3):
      dt-bindings: display: vop2: require the output interface id in port endpoints
      dt-bindings: arm: rockchip: add NanoPi R3S-LTS board
      arm64: dts: rockchip: add NanoPi R3S-LTS board

 .../devicetree/bindings/arm/rockchip.yaml          |  5 ++
 .../bindings/display/rockchip/rockchip-vop2.yaml   | 13 +++++
 arch/arm64/boot/dts/rockchip/Makefile              |  1 +
 .../boot/dts/rockchip/rk3566-nanopi-r3s-lts.dts    | 66 ++++++++++++++++++++++
 4 files changed, 85 insertions(+)
---
base-commit: 4dce97c6c265544342e716e62fd24bbb232590c5
change-id: 20261227-bradfitz-vop2-endpoint-interface-id-0184d2b87577

Best regards,
--  
Brad Fitzpatrick <brad@danga.com>


