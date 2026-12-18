Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF6260A3803
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:12:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VGVgjKpH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 720BB113AD0;
	Fri, 18 Dec 2026 23:12:28 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6B325113AC4;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4871945E44;
 Fri, 18 Dec 2026 23:12:17 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797635537;
 b=OfNWjljuMcRAhMeMBC3XN6b9OAFyqZGVfw6PpPDf3SgnKO6lF+1Vg9n95vZGLuw3AtKS
 v0j+qvftf0G5E3PLq+xdODRXTWcymP+BDVkAaYYdbaN1CMWAKBvK20lkADlLU6L/RWnhg
 bUf0GFLjcsmLH7gIxGWw8dCbyYxGNexBdQ38FxT6EWrSlUom++l5FE1CiuVRjcOETrM8b
 X0I4y3bEiEVtgjqt+ciTZ9cfAz2eE/1phrtZD7POU8QEwqxaGQpUaDaCtNtLq6JjjLUMr
 VC3pE2m9tutPNYIKQZhEVAD1fSCs8CMCkjbBFtt0LzB1meFCvND/1yFFCeAI5o75z3w==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797635537;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=plzOdtLjCNgDKkNOgx9m+JhdSZIKk5r+bWLr2vrLCnU=;
 b=bGzK5p1HyoXRHdm9JcdPzCls0sm1O8WklpE07KNgSTqyF/NSRjj8Db6PNzlQwiFtSZR/
 ew3mbxgPMY85lVBeKQ0V0VyRwFEzMjEXVWHq+h1sdyuOJ4z8ukdUizUa4bXaWdyhieckO
 ozyGcZ2C+1q6DSE5M8/l56pEyp1sqvbtXZ0ecBwm5z5h9nm/th76jZlTkE1BdWKGJ1Jg/
 k3058L5dP0Z3/ixca/t5Eu4sH49bffvZiGQ7xO0hxbY+cZRcERP1ZOEGJ9z99recRnuZm
 ZoCQwdVaWFFoyhmZ0ouPUl9zUHYLuBp6GiWAWvrcZnKkLBUDT0TiMlQfJQW5OX4CDTw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AEE391F000DA;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797635537;
 bh=plzOdtLjCNgDKkNOgx9m+JhdSZIKk5r+bWLr2vrLCnU=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=VGVgjKpHf3NKzse2WY5Ovqa4Urgb6ZE5JmooGbpC+jv9Xd5ywBlq8TQyrsD+44Jap
 FPF/znHjnouqchIbMxz4fnfnZiOkVYFVD5z+vwJisjf0xE8ZStV9VMW4nA9AaB9OyE
 y5htZ5nJ9toUv1UwEPiaZmuqT1Y/YlXHMbfU7MlM3/gJFTk0OpxPRVrIwjHN2ec/Xl
 GyZRLN2FZ1p5tDHteGXK3bz1+9n5pbAwOBjXWMDVTyAXuRw5kBu+Wk60k60hEdFxBu
 R8hNsxXe/gOjZfiSc8UzxYO+idZkG8vO3cAIcFfWsZkU28lLbdaUFc5TfmfFPMnTAT
 hZJ3/P8SMUGmw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 29C0C5554F;
 Fri, 18 Dec 2026 23:12:15 +0000 (UTC)
From: Dmitry Baryshkov via B4 Relay
 <devnull+dmitry.baryshkov.oss.qualcomm.com@kernel.org>
Date: Sat, 19 Dec 2026 01:11:32 +0200
Subject: [PATCH v16 06/70] regulator: core: don't fail the last step of a
 stepped voltage change
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261219-cpr3-gfx-v16-6-34de6f321794@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-34de6f321794@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>, Sean Paul <sean@poorly.run>, 
 Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Jordan Crouse <jordan@cosmicpenguin.net>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
 Mark Brown <broonie@kernel.org>, Oleksij Rempel <o.rempel@pengutronix.de>, 
 Jon Hunter <jonathanh@nvidia.com>, 
 Romain Gantois <romain.gantois@bootlin.com>, 
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>, 
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, Ulf Hansson <ulfh@kernel.org>, 
 Viresh Kumar <viresh.kumar@linaro.org>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>, 
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>, 
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org, mfd@lists.linux.dev, 
 linux-clk@vger.kernel.org, Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2309;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=jXAeor2QIzhk0/cmusOznvjipP/25X4SuVgP1wltsew=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJb2mUnywBrioT4xgINx7SpAaiAKKMeNoIjPbQ
 N7Al1q+qOmJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW9pgAKCRCLPIo+Aiko
 1Q68CACSmB0ct+R9g1yyWeYkz5JJ05hAos7rngzXNERL69wLE1SPyAc5F2EHvbYADwwGLfLfuHf
 nJT3XGRLXq54PkEGFh7GEyJeEuqcJNs4eHniMMewMtFiBCS6jE+BLifBL+If6YnkyUrzWvbXxQa
 UC7RClhBOGp7Pozm2vM7qj/SXY8qknOwf9hZiBUe5CqsnebMYHd2LOxDOFzodKSNcoa7MXjbdy2
 zOUY229Jq7iN7sKS04LVoy4kKimv2mQHgB6ZRAmVL81EXi2MZ4BS+UMEJR0we6hmzjBZwGFY82k
 UE+3zgpfsBaCL9fDA2h5kt3wSseJlslbGWnZ52UbFAu0RhZo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Endpoint-Received: by B4 Relay for
 dmitry.baryshkov@oss.qualcomm.com/default with auth_id=1899
X-Original-From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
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
Reply-To: dmitry.baryshkov@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

A voltage change on a regulator with a max_uV_step constraint is done in
steps, and every step after the first has to bring the voltage closer to
min_uV by at least max_uV_step. The last step usually covers what
remains, which is less than max_uV_step, so the check fails right after
the regulator has reached the requested voltage and
regulator_set_voltage() returns -EWOULDBLOCK. On MSM8996 VDD_APCC is
limited to 150 mV steps, and every CPU frequency change that moves the
rail by more than that fails after the voltage has changed, leaving the
consumer with a wrong idea of the rail.

The same happens when the regulator settles above min_uV, because its
selectors cannot hit min_uV or because another consumer holds it
higher: the step towards min_uV falls short and the change fails,
although the voltage is within the requested range.

Keep stepping as long as a step brings the voltage closer to min_uV,
also by less than max_uV_step. Once a step brings no progress, the
regulator has settled: succeed if the voltage is within [min_uV,
max_uV] and return -EWOULDBLOCK otherwise. A decrease to a wide range,
such as (min_uV, INT_MAX), still walks all the way down to min_uV.

Fixes: 10dfd36f0784 ("regulator: core: correct convergence check in regulator_set_voltage()")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/core.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/drivers/regulator/core.c b/drivers/regulator/core.c
index d65b75c48006..4b030aa127d5 100644
--- a/drivers/regulator/core.c
+++ b/drivers/regulator/core.c
@@ -4222,9 +4222,16 @@ static int regulator_set_voltage_unlocked(struct regulator *regulator,
 
 			new_delta = ret;
 
-			/* check that voltage is converging quickly enough */
-			if (delta - new_delta < rdev->constraints->max_uV_step) {
-				ret = -EWOULDBLOCK;
+			/*
+			 * A step that brings no progress means the regulator
+			 * has settled, possibly above min_uV, held there by its
+			 * selectors or by another consumer.
+			 */
+			if (new_delta >= delta) {
+				ret = regulator_get_voltage_rdev(rdev);
+				if (ret >= 0)
+					ret = ret >= min_uV && ret <= max_uV ?
+					      0 : -EWOULDBLOCK;
 				goto out;
 			}
 

-- 
2.47.3


