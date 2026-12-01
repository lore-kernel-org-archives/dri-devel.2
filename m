Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B188606A31A
	for <dri-devel@archiver.kernel.org>; Tue,  1 Dec 2026 09:02:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MfasrCm4;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h3pEcQVi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FE3E10F66E;
	Tue,  1 Dec 2026 09:02:46 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 711FF10F66E
 for <dri-devel@lists.freedesktop.org>; Tue,  1 Dec 2026 09:02:34 +0000 (UTC)
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B16nZsv1232591
 for <dri-devel@lists.freedesktop.org>; Tue, 1 Dec 2026 09:02:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:message-id:mime-version
 :subject:to; s=qcppdkim1; bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodW
 NY6ihkbs=; b=MfasrCm4CPkLMGdHcyEUrVsocECkKGEV9cGL3lptfPt5FKnnGEf
 aYof7McbNuHcQsyGRDCwCqy397jGgJx5cfsvUEiSvnvUoA0Rc/U452eQBH1WnCP6
 QZlJLXbkCJaUFOTNlMDRfjpbk+x97RF2ZD6ilomLtFALt3voy416sS/ebNUgeCxw
 2m4vD2r7xbSDGiT7Ik2XydjB+9980XXXsc70m1Y5YwRf7CX2Amhs0sJQYZ55OF+y
 /mGNmC3J5WPNzBTEFU1R6O409uuyzYuM43DGkmOWmE/KJsfyIy67gEjivrh19SOA
 X/Ks35A6upiWlKedyEiL2TawHe7Vo4rSFSQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j9sadghp5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 09:02:33 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-3b574438300so2684331a91.3
 for <dri-devel@lists.freedesktop.org>; Tue, 01 Dec 2026 01:02:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796115753; x=1796720553;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
 b=h3pEcQViTBUjIiIjW9/mwjbuzFb78a9E8tSNWfn+QK80uO//tHJAWxvjsJVZ5VI2NO
 tYgpKHS4zleGDSbGDFxs0O/4Jgp1oU/VN79upCgTCwfbIRsJgce18P69e3B17fRFLWRI
 sPPWRvWQ9M8Ac/3irI45ccCM6HfsHAulRxAgimcQfuOaEXfi4YVAwQE1R+UEuDaacwOe
 +xrlLJJLPfI390SYKXtXI4yzw1ARl9TP1TUVnMOMyc0U3g8wH1++lW3FaJphi+0Y9DIp
 RiR/I4Kzz1pKMI41Vj2pFbg8off2ZgeKdwMI7ipP1JvPuvNHJZjPQ/X+oa2ci84n+XnH
 8cTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796115753; x=1796720553;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=C2GAv9FNjBLEtbkIDO8V9G6TAoDzDbGGodWNY6ihkbs=;
 b=bZlT0iIHg/4KyICLKztNTo8wDLDpJW4L3CYiiH7IHn1IayeNAVB5I34u0y8gppQBXu
 H7lQKzk0MsogmHHAcP2bIcdhS1Fdd4w8X0ahR1PQSaELWJ9Lz1Hc4elLToWlBRgwvArM
 e/nOom6pIK3BtfH8uP5F4Usada+umT2RDd48DhcoN5bspPtSY2k09a/53SkWJ8Gq6Dxx
 3FgOnigghYW3hJ00Srpu22IGx6aZPixw8jwvC97P4Np28VRaLZwNdUwG96JBN8Nvrn72
 wZjie6xgyIth1ZhLuX9jTOMVCjjMNzsvSCv108n3LRndOpx4hVpErO/AIT40CsfAN7XB
 eS9A==
X-Forwarded-Encrypted: i=1;
 AL+hErG7L0x+UbdpurIRJJFhiKYS10oItPDh6hCkipBRgUsDbyqSn0eESBstJ7M1KnHhaxEWtwCsRTA/nwo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+Slb2xXCLe7zcka9Yg1gOJPNtvdxsGAyFz/aEnvbeD0QCjgTlp
 0d2TrpwZJ9Igk79Yd+EF5ujFSQ9cSkRceK2Goc5acmasnAvXbtQs6OY7wiWA55s8DDl7HwOJY2H
 Bmk+PcJ6+v1xqnWHgPzar4wrNfWCUcmUnTELCPsBaITHLse6dGPI+rvsj9ai9x4Qpu3GqOuE=
X-Gm-Gg: AZFdTZcYRcptt7kcGyGpHo4+OqsTuPlMVK1lcPyNmudEEA98CC4R/iO5IjqmTJJrpNX
 3vx0bqjp+uasnMXj3K0WPem+8AihoDsr1GGG9+zEPlshyOOTh9/SA+m22hGobw1s8AKPrrUDJYC
 B8bQVYTinVqikc1jw34wXw72gxclK94ABpSnCK3g10WrFwNsHABj702/wWTpafzhHgVyYT/uSkF
 9OHuwSd9SyC8omcsbZdqQTR1AK10edaDYrCvzlqXThMyilKm3fQLgsWE1GicI21fn333KzgiA/M
 CjCjeIwLLv3OEUCf3SlKt2x4A6yd1ssNWDl5uznNrbS2gwnbfAr7mJWxI1dy5G5X7NU48uKCIdz
 yymstcGKAm5famrl0Mwd6JT11rzKTymQATX2efn10pkI6K4fsxNH21sCjOsyvkp0vYfhXFtxMpu
 uSVTQVLgVsbDm3k8t9uA==
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id
 98e67ed59e1d1-3b41c8d9280mr32688552a91.20.1796115753315; 
 Tue, 01 Dec 2026 01:02:33 -0800 (PST)
X-Received: by 2002:a17:90b:2701:b0:3b0:ab34:afc8 with SMTP id
 98e67ed59e1d1-3b41c8d9280mr32688523a91.20.1796115752825; 
 Tue, 01 Dec 2026 01:02:32 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com.
 [199.106.103.52]) by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-cde6d002a77sm19099763a12.16.2026.12.01.01.02.28
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 01 Dec 2026 01:02:32 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>
Cc: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: Add adsp1 and adsp2 labels
Date: Tue,  1 Dec 2026 17:02:19 +0800
Message-ID: <20261201090219.414376-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: S8FTZ1Qcbjz7C3Wphxr3Y2BjHStWCHa5
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX5MeHdljXnHl1
 qq3bw7NaxejGVBLr60QeH/BvQ7BPTOV0Yg5E+QCtw9bTEn+mMf7KtREU9hMwPt8l+/3tzPFqu+0
 2Lfms2z8CX/W+RKYAlPRugZ583ik53dhOSBkHX/yf65+wY1U1c0o6e0ghOAfoqiuM0dNuB9PPe4
 iLjP6o8Zgc7hxQj+va9TMKpiPL7N5jxA8GUffu6/HAzT2rEqD0QklldRVEq5lBDh0GhAMwjmXPd
 J7WNZiopVbbMJAtTPbp0ZuSUDuIZSb4yUGU42BDHXFFCQRrbYzzZIsvwuUx3fq3AWuwi49WkNCN
 fmJNR0MhBYYa7wPJsfBemEqiyDV5V/2YdTbFijKJKY8P5mALe0qd3j9xLhFO3SFz2FpP/Hd2uL0
 /SiQBeXq8R14OGun2tUSkPhNqjKMRpfgsKGZYwKFbzLTdsI7/kPHdnmKJH2plTJ9GEBBy2DEB71
 DkmPbE6rN8LZrk+UumQ==
X-Proofpoint-ORIG-GUID: S8FTZ1Qcbjz7C3Wphxr3Y2BjHStWCHa5
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDAzNSBTYWx0ZWRfX2SaQJXlQ4Hi6
 wgPSicVCCuRS9+j+iBjk8gyz2nJE7tPoXEGn9RceVDAPMjKHm2CsilX9j8zRRakgdpvvfGiniCv
 SG6W/IqTNs3shpXWvOUTclWIvSVDkwE=
X-Authority-Analysis: v=2.4 cv=SpUFe/O0 c=1 sm=1 tr=0 ts=6b0e8d29 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=vKo5XRuFOrhUANs-OLgA:9 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_01,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 adultscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010035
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Nord has three ADSP instances. Add labels for adsp1 and adsp2.

Signed-off-by: Shawn Guo <shengchao.guo@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6b6ad95d5cf4..6db0e95475db 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -33,6 +33,8 @@ properties:
   label:
     enum:
       - adsp
+      - adsp1
+      - adsp2
       - mdsp
       - sdsp
       - cdsp
-- 
2.43.0

