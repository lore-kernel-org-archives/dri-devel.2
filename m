Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0968606A324
	for <dri-devel@archiver.kernel.org>; Tue, 15 Dec 2026 13:33:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IvlQ4IMv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kiYGndWt
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5881610E8D7;
	Tue, 15 Dec 2026 13:32:57 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC6A710E8E1
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:43 +0000 (UTC)
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFD1d3Q4090949
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=; b=IvlQ4IMvuOu1OIdI
 zuTv0Qcuu+QELZH2VHKhbzpiYqnwrhC5uTeSILEd6Tru5GZGUqj89DaiOFVH5BHh
 0PnIDEUPcnqO7SYKyU14yLaT655bftFI6ZBtWAJyCn94G/wmWqca9ask0JU6C1+G
 6wQv1610knSs1Mk7LH5tNb4wfvohHtCWQJo/Zge3aqsMBPu2YfYOp2ZC8RgIhSE+
 B0Vdel/zUzOrubzfN426XzdMjapNEnYnSHoNTc8UfMMxC81bBPMKH84ZhGtRgWbT
 dsRRK/FZ09/4bPJP3iTjlFUR45eHDmsNXqsOhcVyH9v7mc303rSq6KCOeZ1hy3B4
 1L2eDQ==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com
 [209.85.215.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sbkj7-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 13:32:42 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id
 41be03b00d2f7-cdd9fa2a558so677745a12.0
 for <dri-devel@lists.freedesktop.org>; Tue, 15 Dec 2026 05:32:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797341562; x=1797946362;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
 b=kiYGndWt0Gwo/1ARbqPAgonvjGDVF0UkcE4RPYzkWeR/7wC0trYiBgtDmdKFhorQPu
 gKKwfC2iFgHeBe3siROEOZnXi8oYRREcovXp4qDDl35psvHB1pNyihbtRAHCrsep+BFs
 5SxjJ+6dsXqYVYjSbUpJ2ZHo8Wk6/nYaDDKjf0eJXEUg82lWsnnXEfusdRCWeqTNhdQi
 CjYBPYH4MhPm9k0zQB/ZyhFe4uhEgwlL79MldfNakUNnXfb/GHrnCdWNvhaoRb1VxiI+
 R6XuT/qRxXBuGYSSw2NyxQbggcvCW4mlQgR2tenuRT60oVzWFqTEmNtNkqTUleP1aMxf
 /uyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797341562; x=1797946362;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=UsiTJN5GRtxvThdn2/QShrTYQBbHSptkVEDz1ZScnFg=;
 b=hLMQK4TtcQ6Fadw5L0BAck1eQtoAFrusq/MBQObvCS57XivHLcBbz8JiVS803E0rhm
 yCsb/K3I59ElEFHzpJle/nUtSgm5AJrnNw0YOq5+xHW/bJTcQJrQWoD+5fd31iXH5txn
 cvZzZEfTsbxNxNCyaWthaNCPdC+kfeVC+XO7drUWLjCuii3Naoq15sD2FhkZQbuUgftz
 d1a437Dz4CxIfm31ixvG121BMlVCGNi0MKJzLY7sq7mehvdeBTAuc0KnkwqrJ2N8/f1h
 dLLoSn1uDleJRA06kjBz00z6oM/WnH7tlnFJj6LOyAAjSxd6ZXgEnxDwlyD3brpha8Nv
 7Tlg==
X-Forwarded-Encrypted: i=1;
 AL+hErFTyNUe8uoXUGfJQgBDgSXg5UipnxRpPCOfMPC4L415OnomgXH3AhYpSSXC/M/DA/XEa5oD9xG3Ink=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHLLI0oHQh9MYG2Fe33nm5YVcCBj+qektlA6WVNguXN3ssffTGq
 GaSO1P4MS4Z6Uu7pPnX4Z7vvQgplVuPFvL0lq9cDUv+Z7GDubZKlbtFxgjFwKDpxg/Ty+DNuseY
 A7f4C5YZFcP8WkIKWX2ehXz4i2N+NWpOqxMfXsgDtGkezOa198XuUYzec24qgI2dC4S0fZr0=
X-Gm-Gg: AZFdTZdLGrubWrFZXEpU2whSOs6jrKzupjJW/y9wzQDgWITv+9F+4knjxVxqijhHrsk
 5+7C8muaKOfIIdnX3iGfstGmVftYKSGaDEKnsu1jRaTAQ1OJaF2x/foh9XmcEKzkgaCzPzV40/L
 4C3+6Juxi50pV9IsdZfaTUy8+lB5CzAUEwlCyzJkepxK3IYh9V2moGM1AVWAd+i2SBF1hS6JmkL
 VJ8eQyG60BBL0se05y7M44bx53qsNsCGv1grzUOKCH5M7VcvfqbTAZBvyP5+xhEpQ01uxeWPFf3
 l9QwzJvmbBfNi79v+rNlhvsN5BR1Y3u1NyPvkn5Uf2VkIBbxEBfx3GebanLAVIMl1vQVRV2SJKZ
 GrkMJzlM1yoYJWy2J7QjgH9hcTD51eS//XB9EnKnhXYpHLBAItSav4MwViQyXoA1if4twaHiLyw
 ==
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id
 d2e1a72fcca58-8e9e9047ae5mr7395110b3a.20.1797341561882; 
 Tue, 15 Dec 2026 05:32:41 -0800 (PST)
X-Received: by 2002:a05:6a00:a12:b0:8e2:b392:2e49 with SMTP id
 d2e1a72fcca58-8e9e9047ae5mr7395080b3a.20.1797341561374; 
 Tue, 15 Dec 2026 05:32:41 -0800 (PST)
Received: from hu-akhilpo-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8ef79703697sm2297559b3a.13.2026.12.15.05.32.32
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 15 Dec 2026 05:32:41 -0800 (PST)
From: Akhil P Oommen <akhilpo@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 19:00:26 +0530
Subject: [PATCH v2 01/17] dt-bindings: clock: qcom: Update Hawi GXCLKCTL
 compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261215-hawi-gpu-v2-1-25da554ab8bb@oss.qualcomm.com>
References: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
In-Reply-To: <20261215-hawi-gpu-v2-0-25da554ab8bb@oss.qualcomm.com>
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
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Bjorn Andersson <andersson@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Taniya Das <taniya.das@oss.qualcomm.com>,
 Dongfang Zhao <dongfang.zhao@oss.qualcomm.com>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org,
 Bjorn Andersson <bjorn.andersson@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797341542; l=1859;
 i=akhilpo@oss.qualcomm.com; s=20240726; h=from:subject:message-id;
 bh=wTFwTcUK+IwvXfG8tyUXaWN+xRf88eq1CDO8Zyi/dUA=;
 b=s7Sb/3HZs5cnsU5uX0AL/hO0jbOy4Z1GDlP5fGCkTmid0vl5cYn/K5xo0KzReyTEHux43dTCj
 HFbXRCD7p56A9xj2Be74zduREMF6yNaOLyBCSFeB9YpyW95i3l9nBrL
X-Developer-Key: i=akhilpo@oss.qualcomm.com; a=ed25519;
 pk=lmVtttSHmAUYFnJsQHX80IIRmYmXA4+CzpGcWOOsfKA=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4H4yAL1Dt6HU
 dVQVgJGMBM5cCD+qYVplXw//sn41TXuhC1rXxLQ7QZlFhRGelSwQvIJJ0tQURTowRpjxoolxIEr
 yexQp/uRXd2ACfQ0zMzf8Tn6OGbE8Cg=
X-Proofpoint-GUID: _yd75CebN7lFVLks68lllMgeGZuqoyuf
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b21417a cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=EUspDBNiAAAA:8 a=jUc4rl4s7cgFpAEksFcA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-ORIG-GUID: _yd75CebN7lFVLks68lllMgeGZuqoyuf
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA1MyBTYWx0ZWRfX4R6ibaBtGv9f
 CuqZP6QuvaLnBudrYVUWltlmIRMAKNwmwCOyWZv7hYCKVrAjgKJGaffFRJTdJ4lSNj41w2SswLK
 Zm6nLD/Tk8/DNpbJhW1N/UxLNtNdQl6/kvuvxxzE24BzNTkuXclRtvk/ErkaUVzQ/gaz00Kl92T
 XLRB7Kp+E0yTAPfbMD8PhBUcVwdyu7VPoxPIVL988BeArnUPvnTQbZonu8gEHFKJjD8wf8TTlbw
 iveTSfL5/0/cOv0Fih63oM46NEJ87JxY9W6xbRquR7pltm81sloLVQs48tbyeghfk8ZARwxAt1h
 +2I4qeafDsjNL4WV7+kIQOz1CJvYvNR05/sw/QU+GG+llg481FCD0GT/rvsj5maHgwcC6vQoXNX
 ZsVppLFjn45aCL39fTLG4Y5XDPpICDXBxYhMwR2f5ku9k2stLOxslfCGxptYTYexC5nhGtr4GN3
 E43w0KIEljc/nnMYsyA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150053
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Taniya Das <taniya.das@oss.qualcomm.com>

Hawi GXCLKCTL has a different register layout from Kaanapali and cannot
use qcom,kaanapali-gxclkctl as a fallback compatible. Describe the Hawi
compatible as standalone and add its GX Malu power-domain ID.

Fixes: c25898eb51eb ("dt-bindings: clock: qcom: Add Hawi GPU clock controllers")
Signed-off-by: Taniya Das <taniya.das@oss.qualcomm.com>
Signed-off-by: Akhil P Oommen <akhilpo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml | 5 ++---
 include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h                  | 1 +
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
index 94f84d5294c6..31294e45dc8b 100644
--- a/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,kaanapali-gxclkctl.yaml
@@ -23,12 +23,11 @@ properties:
     oneOf:
       - enum:
           - qcom,glymur-gxclkctl
+          - qcom,hawi-gxclkctl
           - qcom,kaanapali-gxclkctl
           - qcom,sm8750-gxclkctl
       - items:
-          - enum:
-              - qcom,hawi-gxclkctl
-              - qcom,maili-gxclkctl
+          - const: qcom,maili-gxclkctl
           - const: qcom,kaanapali-gxclkctl
 
   power-domains:
diff --git a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
index f32dade67cf2..1d7de06fa0c5 100644
--- a/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
+++ b/include/dt-bindings/clock/qcom,kaanapali-gxclkctl.h
@@ -9,5 +9,6 @@
 /* GX_CLKCTL power domains */
 #define GX_CLKCTL_GX_GDSC				0
 #define GX_CLKCTL_GX_SLICE_GDSC				1
+#define GX_CLKCTL_GX_MALU_GDSC				2
 
 #endif

-- 
2.55.0

