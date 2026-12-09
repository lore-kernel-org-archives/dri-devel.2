Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28375606A31A
	for <dri-devel@archiver.kernel.org>; Wed,  9 Dec 2026 19:26:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jbNXNDP6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GONoJDd+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35FE71125FC;
	Wed,  9 Dec 2026 19:26:21 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C69A1125F1
 for <dri-devel@lists.freedesktop.org>; Wed,  9 Dec 2026 19:26:09 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B9Ish7w1658505
 for <dri-devel@lists.freedesktop.org>; Wed, 9 Dec 2026 19:26:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:date:from:in-reply-to:message-id
 :mime-version:references:subject:to; s=qcppdkim1; bh=JurktW9Q5Pa
 3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=; b=jbNXNDP6cRsbi/EFq/QzjdJX6qE
 0kZmQ4xzigM51BMVJwM9Dmv737ag8Psb89riNWyTmXUXY7b/gDil0L5BEMXQUxnM
 fuE/kzTCAiZIjwqIeKLr34qULKF9iGKkYDzSfV9oBtPmW9dOAuLmRWmuIvRsMwFV
 3eFRhBh6dAEQp2P/DZpO3N0zpGu9y6crJxhduYn2QAupS9lM089zXsRn4/bk9gUN
 yrW8BOABGuQzSWLOJvK0Zh6zD5ngdWW1ATpl4kVd8vnqBpnBfsymTZlYzeaTKAx/
 VZRvODetj1OR+pHpWomQ8idzSUzP+ZBQUi3CCwbRF6rlbx1uCecL26vCiaw==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com
 [209.85.216.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jf8xv9gtv-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 19:26:08 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id
 98e67ed59e1d1-3b427e5a37dso1114451a91.2
 for <dri-devel@lists.freedesktop.org>; Wed, 09 Dec 2026 11:26:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796844367; x=1797449167;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
 b=GONoJDd+Yc3Kj+VmZ7Z4reHXDvpgQfQUuRtFEuwrpmcMTk+E/qsUmMK8py3JevJ9IV
 jetLCR7q2fzgxkvvapedADxwzXiAjFazgcPEeBG5pz57bfUfJLrxMDvQkfMmJD/QfXuV
 N3ZsNfuaDH0GyXNFxNHuB4whX+kjxHG4wxGvqGBE5yWRCOqh3Ck7puSE0WSHKeSVHZsS
 UD43rUWkSncWYfePvA9j587VujU+dRgaDB3ujF5doTaVHxgw2tAFfz65aBPqCCcrBeO6
 E5DXggWoEpX0Xxiry7+6qFyGDA/f8dGT9DcwpbqXu4rWpCAWBsCZ/7u/7mu3B7c4B4ps
 slNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796844367; x=1797449167;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=JurktW9Q5Pa3K2PMRnJ6T6NUgglHBY2GYZ8Ud45Fl/c=;
 b=MvweMamUiQmhGZ+B/QOVtcLwGDPZApBD58Y/0dxpnHNBjDZEVwx1JGC/djYI+bhuBA
 tbEaaAb7At8qcna7VfhE/v8HZMWoYasC327EH665JioAn0Scl+HJMvo4uUNTALHhxkWv
 H4KWQzqOwgTkRbSP4Xv2QtS5YcgOU0JBE92an3TLI4u3opVliqWWaievWeLw2arpRwAc
 YV9Ej4udVxM+EQfQxX+2OAH7Rn+lpY1et7A8G7ik1ZCwq8FMNrE9a+IQJnSXJlDxo/oB
 LgxC+CEBUKshq/1ogNdSA9mRGrzciM2b5aysa5o3iQcF+z7gDkNgG1r6KLE4afENvkDD
 s6/Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGiPlEM9xYDi27Z8UU96pGesyu+RdXxmEYIGjxp0GMM5Y2aZ86xau3G/9OPi46jHtJg+EeR5ebjxbY=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG6Qn+1+5mEgkH1Wif7i1pc69SYlfREmyKi7geSybnHxni/Irqi
 7eAAr8cPHo0bTg0u5oYG8G9/Noo3lONyfmTHs9hfrWGrgqLJmtTQqtcHFwkMINqHvkW94kJk8Md
 U+x9PLwLzMLAhs6fK33h4s8lqFcH9AkAOuyOGUCxqpu87XtN5IU8Dp1p7O6qpfLy3vEuMG5E=
X-Gm-Gg: AZFdTZdck9e9xqVlzY8Dxd7Tebd0AYeNL2x0bgOUv4fp3/s2H5jn7FbDasu1eQMJQv/
 a/lgHyW6puO8djaWhYHHACpxYAT2sYJ5Yi2zMhFjLwQBRVRP0+TMTXERw07R38kPZdlzotmEyAS
 0vj2YD+gL7QTEzLkaezlsnI8vMYnAOj3D0Dfjjq4nbEp2Xe8mRSNDHjMoF64qmsRV+m6UWr5Wc/
 GpPDZ186FeFAYDdnEZkT0IpnYZE9pcVBCpE5+aGoaX3HxCLrxfrbYh8VQlKhwAKnxSfTIf7fu9M
 6sNN3UwGK5ZMJHSCJhSyDp1bat5Gv49ov3Lq7E0J9U6olzNHVtAqobhGXNNHA6GSqyJpxK3qbpF
 XpoKe9CJDJ9rOIft67INglZlAF4uc/z7M8Dr2DM6hnd5QkqV635BcT3TBPoLK7yVj2KHbYC9YkY
 eE
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id
 98e67ed59e1d1-3b86f748988mr4316027a91.53.1796844367126; 
 Wed, 09 Dec 2026 11:26:07 -0800 (PST)
X-Received: by 2002:a17:90b:590d:b0:3b5:29e:11a1 with SMTP id
 98e67ed59e1d1-3b86f748988mr4315988a91.53.1796844366508; 
 Wed, 09 Dec 2026 11:26:06 -0800 (PST)
Received: from hu-mojha-hyd.qualcomm.com ([202.46.23.25])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b89d40b83esm483569a91.11.2026.12.09.11.25.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Dec 2026 11:26:06 -0800 (PST)
From: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
To: Sumit Garg <sumit.garg@oss.qualcomm.com>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
 Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
 "Bryan O'Donoghue" <bod@kernel.org>,
 Mauro Carvalho Chehab <mchehab@kernel.org>,
 Alex Elder <elder@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Jeff Johnson <jjohnson@kernel.org>,
 Mathieu Poirier <mathieu.poirier@linaro.org>
Cc: Abel Vesa <abelvesa@kernel.org>, Sean Paul <sean@poorly.run>,
 Akhil P Oommen <akhilpo@oss.qualcomm.com>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-media@vger.kernel.org,
 netdev@vger.kernel.org, linux-wireless@vger.kernel.org,
 ath12k@lists.infradead.org, linux-remoteproc@vger.kernel.org,
 Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>, Alex Elder <elder@riscstar.com>
Subject: [PATCH v4 6/9] net: ipa: migrate firmware loading to
 qcom_mdt_pas_load() and qcom_pas_prepare_and_auth_reset()
Date: Thu, 10 Dec 2026 00:54:48 +0530
Message-ID: <20261209192451.2978605-7-mukesh.ojha@oss.qualcomm.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
References: <20261209192451.2978605-1-mukesh.ojha@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzi8sIzGYqsEK
 Nv6qQYMZlzNwxbasbsJM9Wj7xEqi+vYb5Iaz3LcnpihOyUjJP2vKJBj8fx6BXxyRJZ4X/Jzk3S3
 ivdOIPpW0sh6eTQB3N9j0rgptXGVBb8=
X-Proofpoint-ORIG-GUID: y5oR5IvN65kaxXMpXIBGnJOW-RhIrg5x
X-Authority-Analysis: v=2.4 cv=Is6L47/g c=1 sm=1 tr=0 ts=6b19ab50 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=ee_2aqc6AAAA:8
 a=EUspDBNiAAAA:8 a=P8P2WCEqvqb6tQ3B-mUA:9 a=rl5im9kqc5Lf4LNbBjHf:22
 a=VOpmJXOdbJOWo2YY3GeN:22
X-Proofpoint-GUID: y5oR5IvN65kaxXMpXIBGnJOW-RhIrg5x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA3MyBTYWx0ZWRfXzNP0+IhZaVzD
 qvm/10NxhphmEbSdsDZ4gexuNnd7ljSaBtpf9npDNJwdyUioFCCU7m+WVyOCloeQkMF540mhgTR
 O1truw/m9LoddXBpyrYTsBenu3ZRbok4+FkhumQ3yYlXOG+cH5OFEG3oOwCgvQOKoWYhZxNeYTY
 6lpjnfPAj5Ryvtum8qrIulVzbyuCn3IiA3lnqSMdpZp7olRSvuGK078mEt+dDTxxpUplBLRnkwM
 1PEw/L+r05B4MDHJ7SIM9DThX1FDsF+5sNxgNobc73Ja3lH5zad+RFBDshXRwQwCvBOaDvGlEJ0
 A9mekq+vne+feDRrtkvwXFXap3dtufW94s24lXEdVd0r0U+iJ+JQ5cbh2nU2iZpPr+beRbxp/vd
 EbrZ3IJdu4EndlRdIlNJqIzo13VE8wBBgCnSuO7ucnh95Np9dXeHDxvbonEgcYXGoZoQYjTH3qP
 frEwHDSsvJlYFiITsEA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 priorityscore=1501 malwarescore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 spamscore=0 suspectscore=0 phishscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090073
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

ipa_firmware_load() calls qcom_mdt_load(), which bundles metadata
initialization, memory setup, and segment loading into a single API that
does not expose a PAS context. Later it calls qcom_pas_auth_and_reset() for
TrustZone authentication, which is the intended behaviour. However, a new
qcom_mdt_pas_load() has recently been introduced that works with a PAS
context and can handle everything qcom_mdt_load() provides, along with
additional functionality such as shmbridge creation and retrieving memory
from the shmbridge buffer when the same remote processor needs to run while
Linux runs at EL2.

Replace the open-coded memremap()/qcom_mdt_load()/memunmap() sequence with
qcom_pas_context_init() and qcom_mdt_pas_load() and
qcom_pas_auth_and_reset() with qcom_pas_prepare_and_auth_reset().

Acked-by: Alex Elder <elder@riscstar.com>
Signed-off-by: Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>
---
 drivers/net/ipa/ipa_main.c | 23 ++++++++---------------
 1 file changed, 8 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ipa/ipa_main.c b/drivers/net/ipa/ipa_main.c
index fa26f36f64e5..883bafbc67bd 100644
--- a/drivers/net/ipa/ipa_main.c
+++ b/drivers/net/ipa/ipa_main.c
@@ -585,12 +585,11 @@ static void ipa_deconfig(struct ipa *ipa)
 
 static int ipa_firmware_load(struct device *dev)
 {
+	struct qcom_pas_context ctx;
 	const struct firmware *fw;
 	struct resource res;
 	phys_addr_t phys;
 	const char *path;
-	ssize_t size;
-	void *virt;
 	int ret;
 
 	ret = of_reserved_mem_region_to_resource(dev->of_node, 0, &res);
@@ -615,24 +614,18 @@ static int ipa_firmware_load(struct device *dev)
 	}
 
 	phys = res.start;
-	size = (size_t)resource_size(&res);
-	virt = memremap(phys, size, MEMREMAP_WC);
-	if (!virt) {
-		dev_err(dev, "unable to remap firmware memory\n");
-		ret = -ENOMEM;
-		goto out_release_firmware;
-	}
+	qcom_pas_context_init(&ctx, dev, IPA_PAS_ID, phys, resource_size(&res));
 
-	ret = qcom_mdt_load(dev, fw, path, IPA_PAS_ID, virt, phys, size, NULL);
+	ret = qcom_mdt_pas_load(&ctx, fw, path, NULL);
 	if (ret) {
 		dev_err(dev, "error %d loading \"%s\"\n", ret, path);
-	} else {
-		ret = qcom_pas_auth_and_reset(IPA_PAS_ID);
-		if (ret)
-			dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+		goto out_release_firmware;
 	}
 
-	memunmap(virt);
+	ret = qcom_pas_prepare_and_auth_reset(&ctx);
+	if (ret)
+		dev_err(dev, "error %d authenticating \"%s\"\n", ret, path);
+
 out_release_firmware:
 	release_firmware(fw);
 
-- 
2.56.1

