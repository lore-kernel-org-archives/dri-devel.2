Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CA99606A32F
	for <dri-devel@archiver.kernel.org>; Wed, 16 Dec 2026 15:48:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mmQKn+3G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A6D0110EE16;
	Wed, 16 Dec 2026 15:48:51 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E38D910EE16;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id CC123446AE;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797436125;
 b=MkgDy4ilRVvzsgUe6mpvEnayngXck7aYlkLkRnCkkgSxQtUhtG4Mxuj9wRY09jZ7gAcS
 C/VagB+aZMX5BBIukRH7QTSPC3Y0T0tLMZO5q6o1+IwgmU4zNhtflp/jmqPz4O19JC7XS
 je5Hjw+VHJslh+BvxJ0RiY+mTXB1hpZySDO80Eu6yWnU/nhGf2U5QD9COz/QOB63UydVT
 FX6E3xHOxSYkS12rEQ5Zpytw5TjpYKaHQHe6ybxC6+Ww7RwG0T3N/q2vz2J0bpoDuRVSI
 HZy+TbgDT6VgLApJoGOAiEVOZX/hsmVK2QmirdEfee3LNhJ9CTXHV8eVcIKzlGo5y3Q==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797436125;
 h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
 X-Original-From:Reply-To:Content-Transfer-Encoding;
 bh=s1PWFSxi64ZVlJUPypQyOczj4LSwDy7lRwHFzu4NUo8=;
 b=rAEbqKtFgop+SEVyoDM8SHG0bojoeEHImw/XnExM/aIBhxJo7TtYJV2FzmdwwvKcbqeo
 vw3/CAOiQztstf2C9NLrjB41KVAS01mryyjX0lsBxC6CqWV28Cy0pYScSNYqKEwjKqnDl
 Ag8OFhB9HMG+8EyBMc2zqskyrGIRrCCyRp+Bl/AHAu7rtVSL4JpZbSVS1lW0LmbgqBwqW
 KETHfC/OyCSeyO2jPTz1EbOQdBfweESeLOFrtflAOPTb/a/JUmaT/5AGANrHuL1aHE8Wm
 ZAM+BfP1NezYceQnQ2JLfpK+fNYedvlsknlpiW4d/cZyV3+xH3wUH3Pjh+5t1XEIZmA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 2BADE1F01565;
 Wed, 16 Dec 2026 15:48:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797436125;
 bh=s1PWFSxi64ZVlJUPypQyOczj4LSwDy7lRwHFzu4NUo8=;
 h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
 b=mmQKn+3GFd+FVyyAV3UhOfD2A9/XECAFtDCIhKSVm/muD7vpQDE35DUdpLGQ3ct+i
 AuVP+MpYcp52v0gCmBFlQ96yJ7nMi/P77leqFGcnXAor3fKQRgxTk3c6MTnt2dRTbO
 6XfNE9yykBWoHpA+Qhx/ldR3LQksqcQM2qVsWUk637Ed4RV7WaSCxy+kCCC+GBXYor
 Ckkdryam470jWyCpIzV/2kzzXeEQO/n9RZTCtfJOFNajT+xpsBuwDqkXMhViTuAsBj
 ZdjoOoo+RXQPe8vPohQ/sR2k9jasDxFCudxU1nVy6zbJ2izVBaJbQR7w+APtvNFNaX
 EnegrKpyox3Zg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id ABC535479D;
 Wed, 16 Dec 2026 15:48:44 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Date: Wed, 16 Dec 2026 21:18:41 +0530
Subject: [PATCH v5 1/5] dt-bindings: display: msm: Document Adreno 620 and
 its GMU
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261216-adreno-a620-v5-1-7c05c2aee974@brar.si>
References: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
In-Reply-To: <20261216-adreno-a620-v5-0-7c05c2aee974@brar.si>
To: Rob Clark <robin.clark@oss.qualcomm.com>, 
 Dmitry Baryshkov <lumag@kernel.org>, 
 Abhinav Kumar <abhinav.kumar@linux.dev>, 
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>, 
 Marijn Suijten <marijn.suijten@somainline.org>, 
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, 
 Maxime Ripard <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
 Akhil P Oommen <akhilpo@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>, 
 Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797436122; l=1953;
 i=patches@brar.si; h=from:subject:message-id;
 bh=XI6yjlfqPjGc6ykYyilElB9LnjzstvF93J4xCuerDU8=;
 b=aLxoALEvqI43lXGoAc4+xWIi/Pja5R2QMlnD4hVlM8ccWAw3KpkOkXKK90JMEqja4N4HtlWv7
 GF9BiVf3mWeCO/Gd0F3p0FTaI5zE6Tp9JEcT9+Z2mNfsWwHk8YnNcH4
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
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
Reply-To: patches@brar.si
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ishu Brar <patches@brar.si>

Add the Adreno 620 found in the Qualcomm SM7250 and its GMU. The GMU
has the same registers, clocks, interrupts and power domains as the
650.2 one. As on the other A6xx parts, the GPU clocks are defined in
the GMU node, so the GPU node has none. Both the 620.0 and the 620.1
(v2 silicon) GPU revisions are documented.

Reviewed-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Signed-off-by: Ishu Brar <patches@brar.si>
---
 Documentation/devicetree/bindings/display/msm/gmu.yaml | 2 ++
 Documentation/devicetree/bindings/display/msm/gpu.yaml | 2 ++
 2 files changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/display/msm/gmu.yaml b/Documentation/devicetree/bindings/display/msm/gmu.yaml
index 8e040e654876..6eb07b67f8c2 100644
--- a/Documentation/devicetree/bindings/display/msm/gmu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gmu.yaml
@@ -217,6 +217,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,adreno-gmu-620.0
               - qcom,adreno-gmu-650.2
     then:
       properties:
@@ -238,6 +239,7 @@ allOf:
         compatible:
           contains:
             enum:
+              - qcom,adreno-gmu-620.0
               - qcom,adreno-gmu-640.1
               - qcom,adreno-gmu-650.2
     then:
diff --git a/Documentation/devicetree/bindings/display/msm/gpu.yaml b/Documentation/devicetree/bindings/display/msm/gpu.yaml
index 3c90a09febe7..125b75537d5b 100644
--- a/Documentation/devicetree/bindings/display/msm/gpu.yaml
+++ b/Documentation/devicetree/bindings/display/msm/gpu.yaml
@@ -435,6 +435,8 @@ allOf:
               - qcom,adreno-615.0
               - qcom,adreno-618.0
               - qcom,adreno-619.0
+              - qcom,adreno-620.0
+              - qcom,adreno-620.1
               - qcom,adreno-621.0
               - qcom,adreno-623.0
               - qcom,adreno-630.2

-- 
2.56.1


