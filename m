Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36E1C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 15:43:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OMwdiFWm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=jRNaLPnv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9F12410EBF2;
	Mon, 14 Dec 2026 15:42:51 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E843710EBF2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:42:40 +0000 (UTC)
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEDjr8E3671817
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:42:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=X7tWRlNHDmfn69lUH/wo8v
 9fVKCcd91eTy9Ww/liaFc=; b=OMwdiFWmfLnKuJ5SY/3wa7oiM6SmIV7CFjsWYE
 LlmO00ujnOf30PJkZ9ca9+cAAkqZe4lCuhyinrZIeW4y5Vd3iZKNJTANLhe9xISH
 NWb+UhL9W+2BPnE2gecaoYPGRjVFyoEoJmMtF6rugotmfNbXzDGEZ3f15m+Z6yui
 5XTP+LyrdCk+rr9DHb/eiFmteslrFArVf6yfLRW0+5XNpd3epO018XVVSMgtKgC+
 KSPUSMTZUr0cx50wJJUvnxmBSQkoxLKNSfrZoS5SkYr4YTXvM+vExXhekQEULIgK
 FkQufPmm88NaHTAnW/0Oitxc5TBnzLp+ei61BDQ8djzMn1eg==
Received: from mail-ua1-f72.google.com (mail-ua1-f72.google.com
 [209.85.222.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1ks3n3-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 15:42:39 +0000 (GMT)
Received: by mail-ua1-f72.google.com with SMTP id
 a1e0cc1a2514c-9907539aff7so2853898241.2
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:42:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797262959; x=1797867759;
 darn=lists.freedesktop.org; 
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
 b=jRNaLPnvCgd3/WRHluo5xILjKa0nNm1tPmGDF8aZZ+c2NCVy/l26vIKjCX6PWLyW8J
 PLgHBdANPei5A35YXiMdyCFvvK+rOeebw7F3ThArBjS3J1zxQZXiHA83bvMmYTqxYj42
 ZYoh05ijILMp6DINK2Qp7oxjaynwixZ6QqIb6VXEKYTChmogGnhID13bn54C/sgNOCop
 a8KgqAlCDq1x0+yTt0gOBonKhR9wl48KKWmFosyTLzlMj76SI6ZJyOgwAOjBUGJmEchO
 GgqnIVryJijiccIc3vIdKUF1IE+5aPR54UlHDPtzJqa9RdUfxggTNjOQq+qDIelu9g1W
 OM+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797262959; x=1797867759;
 h=cc:to:message-id:content-transfer-encoding:content-type
 :mime-version:subject:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=X7tWRlNHDmfn69lUH/wo8v9fVKCcd91eTy9Ww/liaFc=;
 b=NvnHl1Qa5zoUn6P0jfwmzmZ2EAMt8KJuDl5UYDpPDmRaQEi2Y9+VB5HGnS3Um7TI6A
 Kiu8w8Grw8mBFOEe5igUlVfRk8c1rq0I3eiTSikMZg3m4m/4HuKJmYSv7Nl1pGi2bp6s
 Xt5DqLdaMEcYyeondbn6FcbkbtwMaRZ0nqGnpN9EcMyrgjKkLmDsfwN0bRYo1E9wOtZn
 btAVHpfPZlUq1t6fsp3mpzbN+TCgn0wsII7b1Hqajjp2LG2g3PW8CeZp+D7nEvH58j/c
 6bhEpQfdJbDr9WFbMSz8dQtR0o9hx9POz68zkqcUYAQo606aDmjeKM8Ws64VjpfoOYLa
 T27Q==
X-Forwarded-Encrypted: i=1;
 AL+hErE/sgkUG6VzMmvNFYDhQJl4aQbSxA5lT2IGDEj0KhFMbcJOMXLi+8MS1Pc8rOzYYZGv3rMQtauhUJI=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uE3YtMpXPcl2TT4b2hO0IE3wSyO7g0NURN2wfqkmqqVH42gTKWM
 mkl9glr0kFKF7sKQeHvedAqxJtEiVcvV7LwtbJDzoOK1FpcQraxFjb+4aewLlKkxQ6MmYOIJue7
 cq0d1NPyb7NMWDXt4JTSOE4qI5dzfJJ9uSnfgBG0UmZiQFikGpmF8vniLIcPacoetw8KWvCLh5J
 22MWo=
X-Gm-Gg: AZFdTZesWsoyZYnyaOESajeSCfadU9O1Uq2+TYuiOvZktu/Ucg6IIgh5PaC9CbqrF9g
 AqR0FYAwbk5ymulpmWbzzt0xbK5RPPwlCIICHeue6E6ozd9YYONn6KccUjCjLiBPUS3SVeMq3gS
 +kV6h2KiF4QmLAt9VCKGM5VqUGVnCUg3PE7Mt3qf9FGg7n/xkknSJClo8N2Uim0MTYlf3/wREur
 dqEK4Wf50ROjY6Xl+mE/R4JlPOO5IwqvBVAF9b2hUH8+yjJ3yT+HxVylkbQ4uEWIsjHrMp50lvW
 TGaAsykmFhmtc6qifkcm9F+G3PKQjUCC0rG1tLxazRa9TPEgQq5ON7NpNrqD1xQwD7MmaCqUu5M
 4pV96MGFqlAlOoAR8dOM7H54sJVWL/HspZ/ksXV//S6JlsdCEcz4JIoDYtH52L9nlQTkUvV3HuO
 YyUb3VXi9ZQIQ5MyQM8wlBNHkrcvedWo2ZWb0yGl1OT8GEz3zgy1qMCn9lOvRXd95zvdGtH3JRb
 Q==
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id
 ada2fe7eead31-7db8e1dc4eamr3509155137.26.1797262959304; 
 Mon, 14 Dec 2026 07:42:39 -0800 (PST)
X-Received: by 2002:a05:6102:f88:b0:7db:2bac:bb45 with SMTP id
 ada2fe7eead31-7db8e1dc4eamr3509126137.26.1797262958859; 
 Mon, 14 Dec 2026 07:42:38 -0800 (PST)
Received: from brgl-qcom.local
 (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr.
 [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e873ca1ed7sm1747629f8f.19.2026.12.14.07.42.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 07:42:38 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 16:42:36 +0100
Subject: [PATCH] dt-bindings: misc: qcom,fastrpc: document the Seca compatible
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261214-seca-fastrpc-v1-1-9df1da1a4912@oss.qualcomm.com>
X-B4-Tracking: v=1; b=H4sIAGsOIGsC/x3MQQqAIBBA0avIrBNUMqGrRAsZx5qNiRMRRHdPW
 r7F/w8INSaBWT3Q6GLho3TYQQHusWykOXWDM26yzo5aCKPOUc5WUWPymHLwwSQHPamNMt//bln
 f9wNTv8PUXgAAAA==
X-Change-ID: 20261214-seca-fastrpc-cd5cdf7570d2
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1239;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=WaM0NlwSOuxjx7yQb40cKjhQupHohVxcEJxj3LGEaoY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrIA5tJq297m6T1Lnb4cxGmwB9HOsS+XaMJhCHM
 NwTC2sDy/mJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayAObQAKCRAFnS7L/zaE
 wxa1D/9BazDcDTF1vMeyUlDqBFgErRGwMXDDEo8qAwM+h+TxOIsqRvwSifcEyWKfHBJTZZyiEwx
 CKQz909QKkcfkcuO9fZw1Q1XAXRwGuTGm1fl0/yuHwRcCHlG75AdvGlcZEEeUuDmLsw4y/+NcPW
 OY8fbpTX/48RA5EOAOPMhx2qTqy14UXJlXcqedKq8BpMfa+DbKBqPdeg8kL4/leDwHbvZxY4+Uv
 hkTcvgFzSaF6+06yqE0nOo33YZ4DfW6+QmoS2tXabRoqEI73rWxbvb/usnUVmICKY7qJjnKM9zH
 hj3TUrzJZpVVI8h4UEUV0YLiDN8xDBVmeiuvGR72jp1jcg5u7gVzUxPSLMxS4CA4HT8pk76P/UQ
 HpE8Xq+e3JSOQGS829tFyFCzCejEwjPou662H8owTHUZgedbr/IIJUWPULbUuuiDwJjkmOHwvQP
 aVbKpEHOn0RV6TkI0wIhCGzRJgWbwplDnYaLVouF+X18hTDgTZLy9MvAb9Wo+J3CseXbCY0dFZC
 60TZjkU74xanHTptNTKerkJY+6v8WFtO0zMRHMt+d1DcD3ptMaQL/XGma1tzl4j3v/zhjH7uGBO
 2DuRtRR69STMPSFVp48SNmMe/yyoPPQugogPa913CXwB1ExMkJjPIW5TZDm5Y4R8hdpmJFnXPIx
 wnd11LHd3fQ1/NA==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfXxNLG0vG4MVZx
 zmTDtnttaSVki2W4mVzc19XRZ2ukJYv0iwUxVCMxJoZiqeZev6J2EECCX3N76kpUVsW62cJ0Q8G
 P8HkZNXJvEBcVT2lEGP5SbVMWEF51XGjufWCFChiBJq5f84BX265qsbO6Jw6h/XgM7uBAf0tzWE
 UxPHb3AnppeVC18hUd9mVB6RGSSbtje5W+khG92yn9nQvdcvQwm6MJh6TSN9K3d5sDwrp5Umhmv
 X3IEK43jR6X/BNAG/+6RaqO1Givxr6oq4YXjpSBVPycFV6O+DCTEfaipGquKFJf5a3uR5CW6uZ9
 nQ5/HQRGRBz9p0xGVON1V+H+4uq1mBzO4HIh6fCwQDqYeu1nlMgIl51U+kM0qDV/C57a4itP/m3
 1ZbLDdNhcr+bzKVzq+hKk/1yvVgMjpFP4zF2MqgG24+rmEkP6RGur3cYKv7KSWJvls6+Q+rzWex
 SCvUMRp/kuMLXYnY+Ow==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b200e6f cx=c_pps
 a=ULNsgckmlI/WJG3HAyAuOQ==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=VrhwwvcxYFQpEoXUakcA:9 a=QEXdDO2ut3YA:10 a=1WsBpfsz9X-RYQiigVTh:22
X-Proofpoint-GUID: __uO5VjaP4z5eDOupZ-aH8Tm6IQ3J7EP
X-Proofpoint-ORIG-GUID: __uO5VjaP4z5eDOupZ-aH8Tm6IQ3J7EP
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2MiBTYWx0ZWRfX7ep+DewsWtxg
 ufacY1Z4dCxDVbeCtkcaSTIigwjwdbGODO4gGrij3YoffgolLnz7DjiAaOO8o7RfF9qbzPTpBhA
 BWNOWGR6NI73x4TPOkYWCHmb2ZiND4Q=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140062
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

The Seca compute DSPs expose a FastRPC channel compatible with the one
on Kaanapali, same as Nord.

Add qcom,seca-fastrpc with the Kaanapali fallback.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Qualcomm Seca is an automotive SoC with 12 Oryon CPU cores that's a
slightly less powerful cousin of the Nord SoC.
---
 Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
index 6db0e95475dba3a8fb4bdccedfa4ea2d4a5ccabf..2af5dd29f57ebc6961e4505ce25da3249a0d7c4b 100644
--- a/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
+++ b/Documentation/devicetree/bindings/misc/qcom,fastrpc.yaml
@@ -28,6 +28,7 @@ properties:
               - qcom,hawi-fastrpc
               - qcom,maili-fastrpc
               - qcom,nord-fastrpc
+              - qcom,seca-fastrpc
           - const: qcom,kaanapali-fastrpc
 
   label:

---
base-commit: b9e6e52465c9671bf006314041a9f8fd5277f9b1
change-id: 20261214-seca-fastrpc-cd5cdf7570d2

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

