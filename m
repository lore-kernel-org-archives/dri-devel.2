Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F017B606A329
	for <dri-devel@archiver.kernel.org>; Sun, 29 Nov 2026 12:33:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=auD3QdDW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 17F4110EBBA;
	Sun, 29 Nov 2026 12:33:14 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C791D10EAD7
 for <dri-devel@lists.freedesktop.org>; Sun, 29 Nov 2026 12:32:55 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9D849612C0;
 Sun, 29 Nov 2026 12:32:55 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1795955575;
 b=jSnXm4UYn4iMgyj0Lu6XHz7IPXjhBUc0HqyCmAKFiAsatszCQf/DWEureNf/4GRcxHVu
 wcHOwRLREGm7Ewn1k2BZ8nVvL79w2/mAFgCDzVkOmRLUimcQhsYl7VKK4p2K6M36Wbp+g
 +GmZr/GmqGzuNNAzUtoxLXGITokYdEHBX/5Q8kc0FutuAiKRe2zRf/au4Sd8EKfX4rXmY
 Yp7y+KAP/Pm20yMzjh+LkPuTU90wuHXCzpYoVZTx4T0a4/KTgNcPxuxnjE7mEjM3hhllE
 6GpM0Jztdee2xNGwo0ERb7j7zF63pZ3FcgnNwdeI4rHvU3bUAlrO+AVagMC0eZymPaA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1795955575;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
 X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To;
 bh=GH0JIjEz5Mql19Bb5izGXCrW/u9b6meCFxkgt5ZwPRk=;
 b=bYQYGLIeu0TNNCewLRkU50f/kTxPH0WTETW2MpDQUEmaw4XnOj7dbhOEtqSEU97v2qjk
 gRBbQfgvRfKU98cAwk+oMMAnxC7F1Nm3BO8z3Qn3wR3cpRnf+zOSiJzGzCxLfHdSQtyDy
 9J0ulpjFRsjxBvlaMKmXWCHg2QcuzCMLaBOoqQfgChAFkzmn3DzA1ERBfj0K9AZ6LK1z5
 gYk+6BqaZ1zf3CsH65+6+j5+/RT+X4oLGUdQr7efdZfSixVbkL/OG+M2Y2/+TX4Zi5UCi
 JilXFFgRAktbRpShCRuuLAViCTKlw9BH7UeGfKndLAxhgLIVQrMt6JZ0+oL5+a1rQQQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 483791F0093B;
 Sun, 29 Nov 2026 12:32:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1795955575;
 bh=GH0JIjEz5Mql19Bb5izGXCrW/u9b6meCFxkgt5ZwPRk=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=auD3QdDWTJI/3BKfJ8LM2wvMc6hUf+L+4eBS+JmGhPgSoGdxaYyCysy+vbrKi5Htr
 A/FPW76ZUXhkqb59Eqi8WQp2kkCMvZUJ11rWEsrfvf+U4NHmB1lrP9n8bkbAzZpp8m
 QY3cd85KCCyvIHw16WlpcjR7XYjIhlmH+1Z53X6O4oCLCstUAcdbhC45GONVZQq9yw
 rQ0HNXa0Q9f8LmF+64/VoL8KJu61QXhV1LAHlsvpN3wZNBnSl58Re0f5GlSCD8io4e
 Mfkb7IbPurKtRWCtvzM6MaFkBA3xxouT87b4UUu7cQ440Lmi/gn//wJ3mokEcta9L5
 X/D1oGnHay4Qg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 179E94E4B1;
 Sun, 29 Nov 2026 12:32:31 +0000 (UTC)
From: Cody Kang via B4 Relay <devnull+codykang.hk.gmail.com@kernel.org>
Date: Sun, 29 Nov 2026 20:32:24 +0800
Subject: [PATCH v4 12/16] MAINTAINERS: add SpacemiT K3 display driver entry
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261129-k3-display-v4-12-ce6cf7988202@gmail.com>
References: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
In-Reply-To: <20261129-k3-display-v4-0-ce6cf7988202@gmail.com>
To: David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Yixun Lan <dlan@kernel.org>, 
 Troy Mitchell <troy.mitchell@linux.spacemit.com>, 
 Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Haylen Chu <heylenay@4d2.org>, 
 Michael Turquette <mturquette@baylibre.com>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>, Yao Zi <me@ziyao.cc>, 
 =?utf-8?q?Uwe_Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>, 
 Guodong Xu <docular.xu@gmail.com>, Icenowy Zheng <uwu@icenowy.me>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Sarah Emery <sarah.emery@canonical.com>, 
 Ze Huang <ze.huang@oss.qualcomm.com>, Dmitry Baryshkov <lumag@kernel.org>
Cc: Cody Kang <codykang@vsit.ai>, James Morris <jmorris@namei.org>, 
 dri-devel@lists.freedesktop.org, linux-riscv@lists.infradead.org, 
 devicetree@vger.kernel.org, spacemit@lists.linux.dev, 
 linux-kernel@vger.kernel.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1795955545; l=1120;
 i=codykang.hk@gmail.com; s=codykang; h=from:subject:message-id;
 bh=mTECPNU9I8y32qASJh6ag5rksRiokbv3g9bsDsncyjc=;
 b=OQuPxKyRlCh/AMqnO/+azI1pU2Y1Xhf3rJWohgDXdG4zugeK14lf8qRuJNfCHJPjZgvs9osOC
 1uERQrxG6vrA1qtK7gfNHUt8EjX+GT0CliW/+8jtuMsPRWQcVv3X7iV
X-Developer-Key: i=codykang.hk@gmail.com; a=ed25519;
 pk=Osn6/cs9Su/mHHw4P19cmVc3v2FMQfiWahjsN0vEkuk=
X-Endpoint-Received: by B4 Relay for codykang.hk@gmail.com/codykang with
 auth_id=895
X-Original-From: Cody Kang <codykang.hk@gmail.com>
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
Reply-To: codykang.hk@gmail.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Cody Kang <codykang@vsit.ai>

Cover the Saturn DPU, the Innosilicon DP/eDP controller, the DP PHY and
their bindings.

Signed-off-by: Cody Kang <codykang@vsit.ai>

---
v4:
- no change
v3:
- add Guodong Xu as maintainer
- list Cody Kang with the vsit.ai address
v2:
- no change
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 0afa391498d0e..24ebe51efd3a9 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -26453,6 +26453,17 @@ S:	Maintained
 F:	Documentation/devicetree/bindings/sound/spacemit,k1-i2s.yaml
 F:	sound/soc/spacemit/k1_i2s.c
 
+SPACEMIT K3 DISPLAY DRIVER
+M:	Cody Kang <codykang@vsit.ai>
+M:	Guodong Xu <docular.xu@gmail.com>
+L:	dri-devel@lists.freedesktop.org
+L:	linux-riscv@lists.infradead.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/display/spacemit/
+F:	Documentation/devicetree/bindings/phy/spacemit,k3-inno-dp-phy.yaml
+F:	drivers/gpu/drm/spacemit/
+F:	drivers/phy/spacemit/phy-k3-inno-dp.c
+
 SPACEMIT RESET CONTROLLER DRIVER
 M:	Guodong Xu <docular.xu@gmail.com>
 L:	linux-riscv@lists.infradead.org

-- 
2.43.0


