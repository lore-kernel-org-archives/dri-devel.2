Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6ED0A606A32E
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:08:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GF4qutHF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=EGAbnqZT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 411D310F2DD;
	Fri, 18 Dec 2026 23:08:17 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D51210F2EC
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:03 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJaKq21558522
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:03 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=; b=GF4qutHF6g+76z1Q
 XndyI8pngH9IHX6Sr0KC/YSoZDN4gigdvZUNpFqv1PHv9tkrbhWlKPO++NTICybL
 JUBMp0VoWQRJxuip9s1h9rX5U5YCJGvlDgk4lFhKwyRieojwVNGbjmcQ5mYWwgc7
 lqWADegZSxHqG8G+lKg52gfN6YXurTZBWG0CqfAOg4HOZvdOOeQ1XgBoskUUh806
 aKFm1jf0MkWZlzFIOLV0t2zXEQpN4tfWlwVPLcejw7VqpwLe4cSEoMk3rgtKLMDp
 Hn10cQYEtoDh23WXsMYUgf6YpEKXs8l0jKMID3TpZESQKJdkUCpzD4t7mREp6nck
 ekHBrQ==
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kxu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:08:03 +0000 (GMT)
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-921dd762487so58015206d6.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:08:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635282; x=1798240082;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
 b=EGAbnqZTdkwyB7vWcx6yYZtLPFmBGGh7TWsUCuEXPgzOSIQDHlFqFfC5pJ2k9DWu3I
 CZhXwyphV4s7mWJh+DeAclosCWnCS8ToKuwtNXzKUMufuxusUnu7YRoik8Ms5aAsCbtj
 IZfRkZi/u82GK1MWDCD84ucRLENVpzO+gUIbm6dsWlb9LD1GADu97t+kVRB9HQ24+nvv
 uhrrilFkOtns7fLxyJuELA3RQdI2c4tm6Lcj7+KHqrGVCdPdyoJKBibeJigS7sHSAXNB
 r9kO9o+TiLS/b6uTzb8H5aMaaLcClQMb7GlDbjcAwhtMuW6JmA54KN81j+CaRQrDdh5H
 0amQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635282; x=1798240082;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b471I/TGUW1G9GRUHdbL25tw3LBmcnuOhA03ISeXOao=;
 b=XHBXsOtMZGjk8hL7j56zW9oiGdGZCaeYiMkAHBboM1e6qr7LFNpvjhfxVRUstaC6TO
 3oyLX+/ZsgvqZzwqQrvPmq8prgXa0b5IkyPqmzZULNiA+cjgOEyy8Ij0WjvnTJsusMc9
 yIOUnopuV2Uarwuybve07RiRXErfJmvQ23/6AbxVuUyUtgYGBOjy61dFuTbA43eHUsFi
 gdcoFOojNNIEmvGyXydZNAFI/MwMHPucLLi8NoSvWdRsVrEPJgYbxVzOUO7yDeAaF0Lo
 RkFD9aX1tuIl2pG3FRl+36FUhfy9S9b2EtpMCTFakXaeSGto++h8dTOupQ8+IayxpDfR
 79XA==
X-Forwarded-Encrypted: i=1;
 AL+hErGofF+t3dpGADW5z9izNCksrnjAnxhUH5gYLXimJyazoT9E9D0BkX/EXmC7jjk4zaR82T9O7XoX3+k=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhcvWJKd0PD5GQSjArHXqv+fU+VdF6OY0wZ8p1Al9sLVThwJPF
 YhqApeOkuGtZQA1qADT3nH1Xq+r5IE+Xw0LFz2g+1WVjd23+Qm5Y3o4GNmZogo4bk5LTJ7RoSIl
 ZAANqvCGphCpz501hx0Ux7mnvt7WsaW4SOXSLSn7XhrmeYOOiBgqeOj2z9lNmuw9nTniuFq4=
X-Gm-Gg: AZFdTZdz5g1Ty4Yt+ZJSmb+9QCsr+kGGceMkG4XLFkdQ0Pean46PRXMgbrsNDDwvVJU
 sTq2kOXHGM+Z/684qeWMS2bfnB2pdiEbrUo+OJmXJS/whh4bDMevMffTIa5Lw3GqCuenliVRATe
 wqJu5fT35hX8bvD3GyNpaFqqJPdcrvDoaLaDZmuTIINS+fIaxDnNGuKkrJUutU5FQTyh0ho4meX
 zKZoRRnx6URE02BtXdiA7cnu5LwvQPmKTXuv/LzXxWz/Gp7lYCI6VG8FXZJpviEqr6/EXq6yCKm
 cVDU8MAhehsgKMpSnd1qz9EPTz4cXesMfbueLdJeA52i0QKgTKPglJ1hcRr+YQV0st/9Qv8p3Th
 zz+I3i0scLmbDBulXDf78eTgaQMEWgAOjGEjpfQCtnRVqAidDTWUOCqAwC3B7iHgml6JwTh0XZi
 zyskU7nchMeiYaRG59ijdbEkydOJ4xRMghte+HoFe9JQJI0R8WsvvNKnKYMRVKj9S4UNC7+rTh
X-Received: by 2002:a05:620a:f03:b0:949:6d95:f63a with SMTP id
 af79cd13be357-951e2ade124mr949485a.78.1797635281828; 
 Fri, 18 Dec 2026 15:08:01 -0800 (PST)
X-Received: by 2002:a05:620a:f03:b0:949:6d95:f63a with SMTP id
 af79cd13be357-951e2ade124mr938885a.78.1797635281248; 
 Fri, 18 Dec 2026 15:08:01 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.07.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:07:59 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 01:05:31 +0200
Subject: [PATCH v16 47/70] dt-bindings: cpufreq: Add MSM8998 and
 SDM630/SDM660 CPUFREQ HW
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261219-cpr3-gfx-v16-47-1c47a84870e3@oss.qualcomm.com>
References: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
In-Reply-To: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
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
 Conor Dooley <conor+dt@kernel.org>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Oleksij Rempel <o.rempel@pengutronix.de>,
 Jon Hunter <jonathanh@nvidia.com>,
 Romain Gantois <romain.gantois@bootlin.com>,
 Robert Marko <robimarko@gmail.com>, Bjorn Andersson <andersson@kernel.org>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
 Lee Jones <lee@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
 Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
 Jerome Brunet <jbrunet+clk@baylibre.com>,
 Ulf Hansson <ulfh@kernel.org>, Viresh Kumar <viresh.kumar@linaro.org>,
 "Rafael J. Wysocki" <rafael@kernel.org>,
 Zhongqiu Han <zhongqiu.han@oss.qualcomm.com>,
 Ilia Lin <ilia.lin@kernel.org>, Harry Austen <hpausten@protonmail.com>,
 Yassine Oudjana <y.oudjana@protonmail.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-pm@vger.kernel.org,
 mfd@lists.linux.dev, linux-clk@vger.kernel.org,
 Krzysztof Kozlowski <krzk@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5898;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=9XCHt3ZMT6Ykocl8VMXWnQh2NQqj1hBuC9UDdf5uoB8=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJbw4hXccODzpsHlC+x09QAcZauxY9SmMvQVtB
 jcC34rL0jCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayW8OAAKCRCLPIo+Aiko
 1agpB/43ULdW99yRspLTCwE6PaaA8fUX3zicONOp/fXzYcwUCOvYkF9dtB/hRzWfDslvi0VBeUh
 b0fBiHO7IFMmYQ9KszmVL0uI86vB9Gzfdy6eRgEsstp6OOOxv762R4uOKRw3buGfxBr75tfIQb+
 aYIcOHBpkaaFDFyXKWfc9oRB6HmTDqdIn04CfwXIJxaFCcHarfIOl8iybAIlhCwxfjkSyst8f6y
 zuF1rylttqSuNp1bWPdHfhQDEvIRdHw0CArpVV2q8M+QZfpS6LkoiR/B1UzqJgiSsy90agmh2sU
 LUdjSN8xV6oJ//eBkfveBGXmrBf5hVzw2xwTEQ3n+mV1HAPt
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX3PVg4ocs4pG4
 ODTnNj6HFJ/x9wWVNtaDS4OXAwwwOMDdvxnzfXvNVvGeOIZ4q0FpWd+91p7w7fwGn2h0/8P6Wt/
 PAlq+eUPQJyOaOAwgA2LHKKRsuDlv8g=
X-Proofpoint-GUID: Livp9nbVdMgcQxunbkSNutHK9BCMizKL
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bcd3 cx=c_pps
 a=wEM5vcRIz55oU/E2lInRtA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=gEfo2CItAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=eNqZWK1CRdBwyS-syBMA:9
 a=QEXdDO2ut3YA:10 a=OIgjcC2v60KrkQgK7BGD:22 a=sptkURWiP4Gy88Gu7hUp:22
 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXxX46Sxx6BmV5
 /h4c/eFoEuUKjcwCDHjKAlLlQKq8la7++/stEuqcR3duy2f5GOmiLIawIj4OUnGL2O+L3cqPPHL
 jxNMmlhvVrUKsaSDQumoWutxSLCVj7fKSJY72vmGjD+rw0peAHYGP1s/H2xuGc6OZ1Kjfn6dMtK
 LfqKi27DmQ8XF9UvbPHd2ozTV3pba70NKHATl7Q7m7xDrBH7gDAlU39pZUlMrCFFdY8dCqbkdqR
 QJFgsBjxsNCOdAR29MSsna8Fbei0y5rUCl44LqKGPfRGlLWsLS+/lCBaJGY31zIExAMjjnOqBho
 Ab4cvG+mp+H7MKaVRcfICci90Xv8XFxI20YPtFEbIA/ZwNPjc60kZ/FfdqUMc4nRF6s8ve5gsOI
 Gic4Gg8phTkyS6Zbvxbxkn4B+/mMRM2TAtc/HC+7RLigVqKiDDy9K6e7zBQRsLTdNTRLUWbXUGA
 US4Y1LJc6kzHb9lXl4w==
X-Proofpoint-ORIG-GUID: Livp9nbVdMgcQxunbkSNutHK9BCMizKL
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_05,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 impostorscore=0 priorityscore=1501 bulkscore=0
 malwarescore=0 spamscore=0 lowpriorityscore=0 clxscore=1015 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180092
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

From: Konrad Dybcio <konrad.dybcio@linaro.org>

MSM8998, SDM630 and SDM660 carry the first iteration of the CPUFREQ HW
engine. Unlike the later ones, its Operating State Manager is not
programmed by the firmware, so the operating system has to program it
before requesting any performance state. That needs the OSM register
regions in addition to the frequency domains, a clock source for the
lowest lookup table entry, and the speed bin of the part.

The OSM also has to run from a 200 MHz clock for its timers to be
right, and the RCG feeding it is a register pair in the APCS that
nothing else describes, so it is listed as a register region as well.
Only MSM8998 has the ACD, so its regions come last and are required
there alone.

None of that fits the frequency-domain-only register layout the existing
schema describes, and merging the two would mean relaxing the register
constraints for every SoC only to tighten them again for all but these.
Describe them in a schema of their own instead.

Signed-off-by: Konrad Dybcio <konrad.dybcio@linaro.org>
[db: split into a separate schema, add the required speed bin nvmem
 cell, the OSM clock RCG and the SDM630/SDM660 compatibles, maintainers]
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 .../bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml  | 149 +++++++++++++++++++++
 1 file changed, 149 insertions(+)

diff --git a/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
new file mode 100644
index 000000000000..118d00e1b183
--- /dev/null
+++ b/Documentation/devicetree/bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml
@@ -0,0 +1,149 @@
+# SPDX-License-Identifier: GPL-2.0-only OR BSD-2-Clause
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/cpufreq/qcom,msm8998-cpufreq-hw.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Qualcomm Technologies, Inc. MSM8998 and SDM630/SDM660 CPUFREQ HW
+
+maintainers:
+  - Konrad Dybcio <konradybcio@kernel.org>
+  - Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
+
+description: |
+  CPUFREQ HW is a hardware engine used by some Qualcomm Technologies, Inc.
+  (QTI) SoCs to manage frequency in hardware.
+
+  MSM8998, SDM630 and SDM660 carry the first iteration of the engine. Unlike
+  the later ones, its Operating State Manager (OSM) is not programmed by the
+  firmware, so the operating system has to program it before any performance
+  state can be requested. That needs the OSM register regions and the OSM
+  clock RCG (plus the ACD regions on MSM8998) in addition to the frequency
+  domains, a clock source for the lowest lookup table entry, and the speed bin
+  of the part, which selects the operating points it supports.
+
+properties:
+  compatible:
+    enum:
+      - qcom,msm8998-cpufreq-hw
+      - qcom,sdm630-cpufreq-hw
+      - qcom,sdm660-cpufreq-hw
+
+  reg:
+    minItems: 5
+    items:
+      - description: Frequency domain 0 register region
+      - description: Frequency domain 1 register region
+      - description: OSM domain 0 register region
+      - description: OSM domain 1 register region
+      - description: OSM core clock RCG
+      - description: OSM ACD 0 register region
+      - description: OSM ACD 1 register region
+
+  reg-names:
+    minItems: 5
+    items:
+      - const: freq-domain0
+      - const: freq-domain1
+      - const: osm-domain0
+      - const: osm-domain1
+      - const: osm-rcg
+      - const: osm-acd0
+      - const: osm-acd1
+
+  clocks:
+    items:
+      - description: XO Clock
+      - description: GPLL0 Clock
+
+  clock-names:
+    items:
+      - const: xo
+      - const: alternate
+
+  assigned-clocks:
+    items:
+      - description: 300MHz LUT[0] entry clock source (CPU SMUX clock)
+
+  assigned-clock-rates:
+    items:
+      - const: 300000000
+
+  nvmem-cells:
+    items:
+      - description: CPU speed bin fuse, selects the supported operating points
+
+  nvmem-cell-names:
+    items:
+      - const: speed_bin
+
+  '#freq-domain-cells':
+    const: 1
+
+  '#clock-cells':
+    const: 1
+
+required:
+  - compatible
+  - reg
+  - reg-names
+  - clocks
+  - clock-names
+  - assigned-clocks
+  - assigned-clock-rates
+  - nvmem-cells
+  - nvmem-cell-names
+  - '#freq-domain-cells'
+
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: qcom,msm8998-cpufreq-hw
+    then:
+      properties:
+        reg:
+          minItems: 7
+        reg-names:
+          minItems: 7
+    else:
+      properties:
+        reg:
+          maxItems: 5
+        reg-names:
+          maxItems: 5
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/qcom,gcc-msm8998.h>
+    #include <dt-bindings/clock/qcom,rpmcc.h>
+
+    soc {
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        cpufreq@179c1000 {
+            compatible = "qcom,msm8998-cpufreq-hw";
+            reg = <0x179c1000 0x1000>, <0x179c3000 0x1000>,
+                  <0x179c0000 0x1000>, <0x179c2000 0x1000>,
+                  <0x179d112c 0x8>,
+                  <0x17914800 0x100>, <0x17814800 0x100>;
+            reg-names = "freq-domain0", "freq-domain1",
+                        "osm-domain0", "osm-domain1",
+                        "osm-rcg", "osm-acd0", "osm-acd1";
+
+            clocks = <&rpmcc RPM_SMD_XO_A_CLK_SRC>, <&gcc HMSS_GPLL0_CLK_SRC>;
+            clock-names = "xo", "alternate";
+
+            assigned-clocks = <&gcc HMSS_GPLL0_CLK_SRC>;
+            assigned-clock-rates = <300000000>;
+
+            nvmem-cells = <&cpr_efuse_speedbin>;
+            nvmem-cell-names = "speed_bin";
+
+            #freq-domain-cells = <1>;
+        };
+    };

-- 
2.47.3

