Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F90F60A260E
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 19:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JyHdzbAD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7185A10EB22;
	Tue,  1 Dec 2026 19:44:51 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A56F510EA4B;
 Tue,  1 Dec 2026 19:44:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 985E560A75;
 Tue,  1 Dec 2026 19:44:44 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1796154284;
 b=2jQ0c59hd5br304iMYx/iI8Qe5+HKdLItFl+a2YgEDmk1ARdLj3hlD8Czb+BGF+DZroU
 ZgooB9qD1LvP6UljsZ9xOPNBPrQEQiOtAhuOEgNEDv0baQyy049avswbAqlaC0gmLOtqT
 oogNnpQeciwwJ9y7+377DIOiSlSPMwxF1yfCoN19PY+D80dtYYnkSkZTNGiZMvCnNFrty
 OB80XrLjproNRWA20BJBC8t+Npzlguc9l21sqNcZguNFmYsrMvtkJAlG9TutYm7qkcQJa
 jC9IQKt0kW6HkmCpc1Wd2VtFgiYHzW+oSKdFWlazxUOWjZ3gpFx4hhLMybRWm35tmZA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1796154284;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=qIOXLVGgyDtU9+FW5CywvegVM22b4vrvGnbEWYOp6FM=;
 b=zJOhxtZROs0RvgtFKw7dKJNvIlxItNVCkWrXNic02YgC+7Yhg5peKPiFS9RdHj3bzIcS
 XAmVjsPMUhINvX17LYEoWTv0mHy5s34zH7VaZwaL5vUzc0P4ki1S7HtHhnCxmKIxhdTJG
 FRYVPHllIU8qQS4Mkb7or2Sd+Z4DxNYPJodAUXjBSu61FMqHg9l5rlxIMY2Ti/JzlHNQa
 1hdlZtVNVkzuAWLT0SUewG04jujNN7781saT0BtnIqjU45GuMFWhJRrF4MvRaRkjuGkym
 0yqJQ/Xdv+3HwEPvc2BlRLpivAnNsYOO6dFusa047wxc5mzU+xbPIH9VI9B3pbc9TJg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 7DA941F00897;
 Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796154284;
 bh=qIOXLVGgyDtU9+FW5CywvegVM22b4vrvGnbEWYOp6FM=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=JyHdzbAD3hy5DbpYFcWDuy5/jmBDtzB9yFfBmC+do0+rm9huqUAq36OVK0Y0ASboM
 2rtfynkw4LFdhIDhNRTaEKamHFogyKm524pjw+yBz/mMJthuYMMhjMXVy8X9M9LUIi
 nhQnYbBCUx4mh3VEmwkACV4Vhwu5aIZmXR34GqubZkBns04Rz1k8W3JwMwpY4V6+jq
 01Zn6AsakLdPzWDkTWTUsMKTJPLARrvX+l0NC7NZbbgJQL1hhp0jK2U07G5SS2fuxU
 G87MO41YUTJEnp49VJy29gH6flEy2XS3rongCZalSooqmh3REV0wapk8JCVJRiyK3L
 TWNtcSEo5m+3Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 05D754F02F;
 Tue,  1 Dec 2026 19:44:43 +0000 (UTC)
From: Muzaffer Kadir via B4 Relay
 <devnull+muzafferkadir.mainlining.org@kernel.org>
Date: Tue, 01 Dec 2026 22:43:43 +0300
Subject: [PATCH v9 1/8] dt-bindings: iommu: qcom,iommu: Add MSM8952 IOMMU
 to SMMUv2 compatibles
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261201-msm8952-initial-support-v9-1-06eea7c97f69@mainlining.org>
References: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
In-Reply-To: <20261201-msm8952-initial-support-v9-0-06eea7c97f69@mainlining.org>
To: "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>, 
 Robin Murphy <robin.murphy@arm.com>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Bjorn Andersson <andersson@kernel.org>, 
 Jassi Brar <jassisinghbrar@gmail.com>, Abel Vesa <abelvesa@kernel.org>, 
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>, 
 Jerome Brunet <jbrunet+clk@baylibre.com>, 
 Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 Krishna Manikandan <quic_mkrishn@quicinc.com>, 
 Mathieu Poirier <mathieu.poirier@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: David Heidelberg <david@ixit.cz>, phone-devel@vger.kernel.org, 
 linux-arm-msm@vger.kernel.org, iommu@lists.linux.dev, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-clk@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, linux-remoteproc@vger.kernel.org, 
 Muzaffer Kadir <muzafferkadir@mainlining.org>, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796154276; l=969;
 i=muzafferkadir@mainlining.org; s=20260816; h=from:subject:message-id;
 bh=6ES5pbvQz+wq4imWpcKL84ZdtVKeAqyUa8/jCCcccww=;
 b=z2gXpKIQjLBCN2/dfDSKap7yNYxDFGK6cO4sIBRWnCb23B4VOzg4x0qafP2r7e0vFZx/3gjV/
 fl/GdshODLNANTC+8fu2jhMJM/5Chnty/qq9e2mKbkjiRxoz5og0std
X-Developer-Key: i=muzafferkadir@mainlining.org; a=ed25519;
 pk=4zkv4suQ3cYcO4Z7CrV8JSSjEGLBGepUtvQCFjgnYIU=
X-Endpoint-Received: by B4 Relay for muzafferkadir@mainlining.org/20260816
 with auth_id=954
X-Original-From: Muzaffer Kadir <muzafferkadir@mainlining.org>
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
Reply-To: muzafferkadir@mainlining.org
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Muzaffer Kadir <muzafferkadir@mainlining.org>

Add MSM8952 compatible string with "qcom,msm-iommu-v2" as fallback
for the MSM8952 IOMMU which is compatible with Qualcomm's secure
fw "SMMU v2" implementation.

Acked-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Muzaffer Kadir <muzafferkadir@mainlining.org>
---
 Documentation/devicetree/bindings/iommu/qcom,iommu.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
index 93a489025317..9952b9da9a6a 100644
--- a/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
+++ b/Documentation/devicetree/bindings/iommu/qcom,iommu.yaml
@@ -27,6 +27,7 @@ properties:
           - const: qcom,msm-iommu-v1
       - items:
           - enum:
+              - qcom,msm8952-iommu
               - qcom,msm8953-iommu
               - qcom,msm8976-iommu
           - const: qcom,msm-iommu-v2

-- 
2.56.1


