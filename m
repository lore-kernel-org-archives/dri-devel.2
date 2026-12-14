Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06D0C606A31D
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 07:18:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Bh5Eo+fY;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=QZBEJThU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6958A10EB9C;
	Mon, 14 Dec 2026 07:18:38 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7833A10EB9C
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:27 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BE3evgO3970401
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=; b=Bh5Eo+fYix0hfhWq
 ZPXDc8bXY+SHwtnfgt1XZBwjlxzZGZnWAa2rAhw8ozLkMnQn4pMytrw6sYXf/Drh
 oc4WzGbi+l5zfWHaNsowHjl+bziQGaJwvDsQ6PYcBKI4kC0NRuv3kFynn++nuAhT
 wjCd1q3JmQjgCYMLF1w0RLbxUSB94QXk4+Ff3oqFdu0966rI9vHWshWyhjzqFohD
 sYMO2oWM2Zknjao7DB1WhCxiHD9booAdabcduxx6DcU6ygAHX2qIKLdH9Awdxxqz
 pPEqi7JHhMtW+SNLJ5d84Z7O6aSQQVNcLq4rkKB2D+p096YuKeOl9n2q+ElQKZHT
 YPJ1yg==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgygdcsq6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 07:18:26 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-38355b03cb8so4051325eec.0
 for <dri-devel@lists.freedesktop.org>; Sun, 13 Dec 2026 23:18:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797232705; x=1797837505;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
 b=QZBEJThUyA8oO2rnDhgsvxMNQIws+cZ6icOP8YCJw50vWUgFOFc0GPgjtYhnLxWCW/
 8EvLN1mRsl32LYTl70Bxh3vkYRGNQF2b9S9Kb6buwrvixFdjqNQaEgaSXIWVKwfaKR8w
 q6Jh0f74lEJb4bjPMBOl69iOunOOMV5qwVavPAr/sCbfay3Qtrz3827tNF6AnZlzT6By
 QyQl+x6eD0zMR8s7WjCg+cElWkKkG/h712mFBzILEXcH/foW2fdV6TdicSc7DI2v+ADv
 Dm4YUNw+GZEIzj7LM/X2De3y/AQtnNRD0hNI2BTP+/79TQYOHMK1WJiF2+aO8QPXXs5j
 QVjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797232705; x=1797837505;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=K07rqIY6OMGvsMbp2cQ4VzR7QWyHeaqF7xldLB5186Q=;
 b=YGKetGV7H+tMk0sxSQVk/FH0unL49CtH66SkS9v0JyMt716uKS8f1s7mp8rU+jM817
 qO1ZoMRoZWNazpxEsZstT+X+ZGuOG+k8Qf0e5b3hK4EezBx3PhVi3CUptvTtlh+3YwPv
 U3SKCV8geYCjEMMnccBDFuOoPDEqvTC3nueOFZKRfvblFDDm6/k7VjZfrqyVaRSzCCEi
 YIY57kmQNlw85KQUc5UCyMO4pmQWq9jX3fBICN+9UNR8/mCkTD9gF1slhCGc6UkuGZwn
 4NRIQj6K3ohJCp0nzLpddNWpZONrseHoX2RrEYINH56nSRQna5pmcUptsyHyGS0SjYFx
 TfPA==
X-Gm-Message-State: AB4q+uGK9qqYbY8HeSLpAVeGO4obv+YwqU+8JbSXqNPM8ub24nwIL/OD
 eqQ0i6sFmv2hHQJ5WxyI2ghh6nHo+zggWgL6BqP4no4qdS45GPql7eEBmmjCG1K1h4lErMAdYoB
 MDRju7/wsZV0/1tok5GUOFKY/i5KAL2rgcyUv0c5WPjoDwA8HdvSGiA/BZIQf1WddBQ7c9bE=
X-Gm-Gg: AZFdTZcWO0beI8BC4QW/+yOTaPmx84ifuk0jn00BzK9rIufgsBz2sPrlT3o3ggHNaPA
 y8KT4t+8aeUjQ32+8UmogvkhEEu5nZLffT1j62qqJf+2jPPRp9hUSAr0wZrH3SYwpq123HFCNIJ
 dN+Nn/xJby0ZE+cqwV6k0J0vRnkmTbA2OQN7wavWjdZ+ICEimHr46wxs9r+02fgpbw8kaFqDjIq
 deZ7jRxlwpK3O6s4/y2EEAHstuU8773XafahIoz7Vdl4Dg2lqCCwQHRJirmgBf27hsfZNcgRwi6
 BGQNOf6ruL1ZtAxppvpZvMoIOgHCCsOmbAKWiEFRhx9X5bSaPAsDsqyvm7zgfljOJ1cj5P3qJTG
 Ct8LKb4whVINEiry8imP2O3mnRHHyh8TCm+fowKVCyF2IaS67LCPxvnBmG5xer/lpkhmvInmBqK
 y+LEfv6w0BUkofxdbvo5s3QH+96z+gwSSYUaOh
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-389fc96e361mr7299576eec.29.1797232705188; 
 Sun, 13 Dec 2026 23:18:25 -0800 (PST)
X-Received: by 2002:a05:7300:6ca6:b0:386:b08e:4b7b with SMTP id
 5a478bee46e88-389fc96e361mr7299554eec.29.1797232704543; 
 Sun, 13 Dec 2026 23:18:24 -0800 (PST)
Received: from YUANJIEY2.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758ec66sm23461674eec.8.2026.12.13.23.18.18
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 13 Dec 2026 23:18:24 -0800 (PST)
From: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
To: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org
Cc: dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 yuanjie.yang@oss.qualcomm.com, tingwei.zhang@oss.qualcomm.com
Subject: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Date: Mon, 14 Dec 2026 15:17:06 +0800
Message-ID: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfX6ztXAbjXcPz1
 P+AqtQ1WCIZvIs0kIWe1g0cwiET6Nea7oydM5AnHrSEQ8QkfSl3r8y9EVC1CxSJVyPbYL12DJXv
 LZTAaT7r3uWKtnyPbrqXc4LWfHKadGUCJol6zudAdWsrDBw2rRDTzH1+SftJP4WinckXDUeQ6te
 43JDx/DQp3vMjbNGnyC48NZ1+BM2T7OfAXu8lTDc0GVJLOqnzQLspOKS4gcl7E8IMtGHTFOdee6
 JCMwZDinnHQUGYiOLn45uXCTbUP5Tx40ntnPgiY+gwJgj/Dq0ZN5mZWX3HLuzIfieSAz8wfHNnu
 txAAWnr7jRBaOPN2+r+LKi5KL+ZSbUzPF0of72h5NEO2KlKbCQYnP3AylrRl62DlQDp68IWIcS8
 mVxe6rCyEgpRhLi+1dPVhsZavFur5UTad2T/wnHEVYV49viAsYWh9u9qt/jEAS+pnsGMWV9aNz1
 1j5UMFeP+5LB7ziJKuA==
X-Proofpoint-ORIG-GUID: 3I64XqWK8oKJoVUXNuAkZFwq59B226SO
X-Proofpoint-GUID: 3I64XqWK8oKJoVUXNuAkZFwq59B226SO
X-Authority-Analysis: v=2.4 cv=FYCiV5+6 c=1 sm=1 tr=0 ts=6b1f9842 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=RF0DpVfAOTr4-BxIoAwA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDAyOCBTYWx0ZWRfXwUpK05n6/Sxf
 DWO7aVBYf5NwA3qktTfUo2V2L/x2D3OHU3bLRrJzWEJCAccvZe0BVQjUyG48dLaI4DeCCDNmwmS
 0+/HS0tbh+pCMdndW+y7jjcDjekKPkU=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_01,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 spamscore=0 lowpriorityscore=0 suspectscore=0
 bulkscore=0 malwarescore=0 phishscore=0 clxscore=1015 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140028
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
with the panel ID CHR 0x408c, to the list of known eDP panels so that it
gets the generic delays instead of the conservative defaults.

Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
---
 drivers/gpu/drm/panel/panel-edp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/panel/panel-edp.c b/drivers/gpu/drm/panel/panel-edp.c
index 66bef06f2c5e..26c288af9ee9 100644
--- a/drivers/gpu/drm/panel/panel-edp.c
+++ b/drivers/gpu/drm/panel/panel-edp.c
@@ -2081,6 +2081,7 @@ static const struct edp_panel_entry edp_panels[] = {
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x38ea, &delay_200_500_e50, "NV140FHM-T0A"),
 	EDP_PANEL_ENTRY('B', 'O', 'E', 0x3910, &delay_200_500_e50, "NV116WH2-M32"),
 
+	EDP_PANEL_ENTRY('C', 'H', 'R', 0x408c, &delay_200_500_e50, "CH7513"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1130, &delay_200_500_e50, "N116BGE-EB2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1132, &delay_200_500_e80_d50, "N116BGE-EA2"),
 	EDP_PANEL_ENTRY('C', 'M', 'N', 0x1138, &innolux_n116bca_ea1.delay, "N116BCA-EA1-RC4"),

-- 
2.43.0
