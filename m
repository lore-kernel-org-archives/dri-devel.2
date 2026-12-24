Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C0D1606A320
	for <dri-devel@archiver.kernel.org>; Thu, 24 Dec 2026 23:31:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B+XLQEYX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZDjb5tjq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D3F110E828;
	Thu, 24 Dec 2026 23:31:44 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 83C2810E6F7
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:32 +0000 (UTC)
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BOKkRtH2522959
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=; b=B+XLQEYXb6loRZAq
 dsfM74lgpKgFK+Y1btmDXXnOdibRsMkGhWgfYb5Uyi5Q01oRx3KMCGs/cdy9/oz0
 atdXwwf12xGvlkcK+MVymf0R0jWqySBA6vF8pn7wl0FgdEQR6DY6LyiIohKp114V
 VEdB+W9GuSyU/kE+qx5qMF+W4Fn/JQbXeL5wmA1ubpbYWzgvy7ZkPbvJXA6zqKqQ
 VVwdKvnG4DWbtSrLSmgQf1WADrAysD1Db0XsysETVSPrvR2NNM5dsiT+5jbD0/a1
 pSFvxnHdf/KKA96YKsMDaWR2iPZh7dV/asV+fIeka4/YA12DdMh0XFMPIdXKGu0M
 DFM7uw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamv9h4-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 23:31:31 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-95275a70b81so623570685a.0
 for <dri-devel@lists.freedesktop.org>; Thu, 24 Dec 2026 15:31:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798155091; x=1798759891;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
 b=ZDjb5tjqVFbE2cEFDePIM5zIiOc3pLm8yTns3URkSN18XZSKltjliyh8KbJ9cpCRZs
 3pyVLi0ipKhRGTn0/jTS3pRgZFgDiJcbnxGdqgZkfK5a57l2y8pbL+IVhmXijybpMzy2
 r9LvjqwuQ3BQYQbQHS/6zKu9pZadnW6jQ5cy5RkgHwZxYHeqHDkkCb7kc1iafLNi3BRe
 qCzZo4o1+rPH+lmmHGwDkhtvVEbuNyz96tCHOXmBZM9BdMhmM70qNixiIMrbvny/WOoa
 vu+tU7JL9mQpy00DFR/zR+oI1Ht57I9uoExEbwPbvEJ4xGEBuun6rFAO4ean/PiGZIB7
 tMlw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798155091; x=1798759891;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sqsDOclykJ7cAxNeSBXnLY9K30ZCZt7Gk8LdPCZt3iA=;
 b=S52dlORPu9+TSu/PZq6Y5dZV4++0srTq2bua/RG+4am7LqG69WCatD4ww//NiHIqQe
 Y8VqKoAf8kkliObJjpxitzSopuxWatNusQJEopbztdHfhuknQK305qsT/Du6EZTLefMO
 YQFaWyB/XlQodhtjqYFNv0ETjHQkilGXVDrEP0kF87rKsqKzfobX3DaSuQGtJCEbBu5Z
 eHYR1X3ebP28Akpysxv3tkrgfOTLDkr3d38thvHTIyQ75+RLgzat9vYlmQyVhOp3i+xs
 IyDi2wE91T05r8UCofOyOCHLDJ2pHTAYkZ1tsDP5ksvfwGMyAGWb5iBYoessZRPL2rkN
 s0VQ==
X-Forwarded-Encrypted: i=1;
 AL+hErE/pqVVrxtaVCyttTNM3h5NVAS7vihEsG9W+SMXOU2m+GCCQqBCJXfXLt+00IVcd3U+IL2fOyAVtXE=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uElyUwHiNwXAY5WKcvnzfBdAf3Ga9rnXO0Bh8Qizpc//Hsc0uON
 O0sQv9ACBlIoSV1Z8sFzXlT6D2VDQFQy48v4jwJgiJJS67gYmyE+hAaxky2sStZaKDxzJ4g+724
 WbsIwoMmejt6dU4XCXeE493DpyM0n2xhBl5yQrZmOofKuFhKpzf2Q9+kMdO1Jdl8HvLjsgCI=
X-Gm-Gg: AZFdTZef3wQj5Jt18SfDswNeXJ/Fz+7DztWb4dJIX8auGKVaqM9UahQwHDQbhJCz+jl
 SZX+REbm8ibPIkWi2al5Uyz/aW9jsBQHJaDg/0eTmGFzew2ybnK9viQVyaZP6khNFtv/vUZOVTw
 +7JIUQqk8MYS3rAkbAHAyLziARIlSfthAe3CwhXOG+NXqTYFFexGvzyqzhcQW74PQjXH7b7CqcU
 y0XhalDND2fjlU7OAqSkcDnJFZmB+LjXK8mR298/zatr9OnzJfbK3LHR/KAwoZUpzZNTEjID9S6
 nfvmGAwT5jlmbItn7gCl08YDVEFfbgTYXS1jzOa/HQkSMZGohpmmd/z3VoGi5JDwsOiB2T4cUlB
 vvHwiiW4IBUnz8lZepgD0X3zDMS8H2K/2niuS9FkXPbgC8vR573Answr416LuXeINGgZcNRtVcf
 hu53YYsp+27m0YF68kVkrroVgIi73z6ZszleD+ecDzvKsWFBtg10dPHWt8JducIv4jFLHTBVtL
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-9559e423cd1mr1998113585a.1.1798155090945; 
 Thu, 24 Dec 2026 15:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:f11:b0:94a:68ac:6232 with SMTP id
 af79cd13be357-9559e423cd1mr1998108685a.1.1798155090504; 
 Thu, 24 Dec 2026 15:31:30 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b8663sm3256097e87.17.2026.12.24.15.31.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 15:31:21 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Fri, 25 Dec 2026 01:31:04 +0200
Subject: [PATCH v3 1/6] iommu/msm: look up the context master that belongs
 to the device
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261225-fix-qcom-smmu-v3-1-66f5809aaf3d@oss.qualcomm.com>
References: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
In-Reply-To: <20261225-fix-qcom-smmu-v3-0-66f5809aaf3d@oss.qualcomm.com>
To: Robin Murphy <robin.murphy@arm.com>,
 Rob Clark <robin.clark@oss.qualcomm.com>,
 "Joerg Roedel (AMD)" <joro@8bytes.org>, Will Deacon <will@kernel.org>,
 Joerg Roedel <jroedel@suse.de>,
 Sricharan Ramabadhran <quic_srichara@quicinc.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Heiko Stuebner <heiko@sntech.de>
Cc: iommu@lists.linux.dev, linux-arm-msm@vger.kernel.org,
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-arm-kernel@lists.infradead.org,
 linux-rockchip@lists.infradead.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=5556;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=CZMwT/fJ1uw7abJRTt4SkBtwcKEnmz32ctKm2eHyeJ4=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7buaodPawXMPW0q8oKn/NDMZ1YvWjOneuKtxTduvIxbO
 ufVvOeOnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYCPcv9n8mv13Kf9f8d9H8
 nnhV5GHOod7o7isPPazr/ELer+/I8+7ruhjf4rO5tL73t1cIS8yKP5c2XO6bEeI29cfzkOizgaZ
 hRZmbLE6yGS1PrFhTGeqwUazvkbPAg6qQbVFls2deVjhQcuHI9cw77w4X/brMdc/LOJExzrm6fe
 4m3Z4MptVrz20zOdL2I/DTZhdNwwU5my5fT98XfXPyg+0vVit/3B+b77lJ8+UrB+3r2nrL0thlj
 fikLL+xMT/K45DV/h2w07uo6mxBuaF18Von1VVyUTlWegy/XJdJV5qlckTkLvb9Zx7zulgquGrd
 2ptBNa8mueiF8vpkrQ5gCZnoVv1nXTqvW9CGDhnfbQG7AQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfXxS/HT/fja6jo
 057/DzERNeWVreRviMB0EQr/vAibfv2h06XfpuxiMQLtp3+VvnsrZMkGQjMB+fVbpPJnJXBZboF
 Iuj1/xfQlUSx7jCsZGXvVy5vpYrwROA=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2dab53 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22 a=EUspDBNiAAAA:8
 a=uOawWkO2UrFjr12J_lAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: Fjkej_0fA0RhQYzCOq41yDCjeul9OTth
X-Proofpoint-ORIG-GUID: Fjkej_0fA0RhQYzCOq41yDCjeul9OTth
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA5MyBTYWx0ZWRfX1FKLSUvmlWng
 ceY5SLFLZaxuH3QReC2ZfVXQGt2RDTv4lG2HFt5gw5eU8Mjj3HVUCc2PsXRcWJlh1+2alhrP2fG
 KvmSK121QkiFpQSZ64Sx00BbW+kz270z8rLhOZMg7R9Po1xGpL8GVSUb57eLyvBw4UOX8Vn8p//
 unFRCX3j/qfJBBtIIGRERex5X7kjnPh6KCNsbBr1wiBs1ez8GACYeqF9ibfpbyzwhwOfilp8sK7
 tlta2hjnL4kjeSniJZHXwLgikJ7dj+1MZKIcu6U7CdwvFh7K+0ZfJL8N1yX+jPUCvUx5e/j2xOv
 NhpPo6FBCwzfiHGpujmJN4SQdU4OV7pWF7jijvvMxYa9vPa7OgNK+ntIgtRJB8V6lVx5O2ofeFX
 3W+PUxkiPxmfBoY5UaigK2yElHGVaBnSkMvXUX9rmesVNE3zToQ0ih0SU77YBZ36MTHH8pZp66P
 n0yBKm7+MOhPttqd31g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_06,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240093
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

find_iommu_for_dev() and msm_iommu_attach_dev() locate the master
describing a device on an IOMMU by taking the first entry of that
IOMMU's ctx_list and comparing its of_node:

	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
		master = list_first_entry(&iommu->ctx_list,
					  struct msm_iommu_ctx_dev,
					  list);
		if (master->of_node == dev->of_node) {

Both loops visit every registered IOMMU, and an IOMMU whose ->of_xlate()
has not run yet carries an empty ctx_list. list_first_entry() on it
returns a pointer computed from the list head, so master->of_node is an
out-of-bounds read of whatever follows struct msm_iommu_dev. apq8064
describes ten IOMMU instances and only a few of them ever get a client,
so the very first probe_device() walks past the end of the others.

The first entry is also the only one ever considered, so an IOMMU that
serves more than one device can only match the master that happens to
sit at the head of its list. The attach path then compounds this: once
the head matches, it iterates the whole ctx_list and programs every
master on that IOMMU with the domain of the device being attached, and
the identity path resets every master's context bank when a single
device detaches.

Add find_master_for_dev(), which walks an IOMMU's ctx_list for the
master whose of_node matches, and use it in all three places. An IOMMU
with no master for the device is skipped instead of being probed through
a bogus pointer, and attach and detach touch only the context bank that
belongs to the device.

Fixes: 109bd48ea2e1 ("iommu/msm: Add DT adaptation")
Fixes: 42df43b36163 ("iommu/msm: Make use of iommu_device_register interface")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/iommu/msm_iommu.c | 91 +++++++++++++++++++++++++----------------------
 1 file changed, 48 insertions(+), 43 deletions(-)

diff --git a/drivers/iommu/msm_iommu.c b/drivers/iommu/msm_iommu.c
index 4e73e5d6c40d..3c5e3e4f738d 100644
--- a/drivers/iommu/msm_iommu.c
+++ b/drivers/iommu/msm_iommu.c
@@ -359,22 +359,28 @@ static int msm_iommu_domain_config(struct msm_priv *priv)
 }
 
 /* Must be called under msm_iommu_lock */
-static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+static struct msm_iommu_ctx_dev *find_master_for_dev(struct msm_iommu_dev *iommu,
+						     struct device *dev)
 {
-	struct msm_iommu_dev *iommu, *ret = NULL;
 	struct msm_iommu_ctx_dev *master;
 
-	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = iommu;
-			break;
-		}
-	}
+	list_for_each_entry(master, &iommu->ctx_list, list)
+		if (master->of_node == dev->of_node)
+			return master;
 
-	return ret;
+	return NULL;
+}
+
+/* Must be called under msm_iommu_lock */
+static struct msm_iommu_dev *find_iommu_for_dev(struct device *dev)
+{
+	struct msm_iommu_dev *iommu;
+
+	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node)
+		if (find_master_for_dev(iommu, dev))
+			return iommu;
+
+	return NULL;
 }
 
 static struct iommu_device *msm_iommu_probe_device(struct device *dev)
@@ -406,34 +412,31 @@ static int msm_iommu_attach_dev(struct iommu_domain *domain, struct device *dev,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &qcom_iommu_devices, dev_node) {
-		master = list_first_entry(&iommu->ctx_list,
-					  struct msm_iommu_ctx_dev,
-					  list);
-		if (master->of_node == dev->of_node) {
-			ret = __enable_clocks(iommu);
-			if (ret)
-				goto fail;
-
-			list_for_each_entry(master, &iommu->ctx_list, list) {
-				if (master->num) {
-					dev_err(dev, "domain already attached");
-					ret = -EEXIST;
-					goto fail;
-				}
-				master->num =
-					msm_iommu_alloc_ctx(iommu->context_map,
-							    0, iommu->ncb);
-				if (IS_ERR_VALUE(master->num)) {
-					ret = -ENODEV;
-					goto fail;
-				}
-				config_mids(iommu, master);
-				__program_context(iommu->base, master->num,
-						  priv);
-			}
-			__disable_clocks(iommu);
-			list_add(&iommu->dom_node, &priv->list_attached);
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
+		ret = __enable_clocks(iommu);
+		if (ret)
+			goto fail;
+
+		if (master->num) {
+			dev_err(dev, "domain already attached");
+			ret = -EEXIST;
+			goto fail;
 		}
+
+		master->num = msm_iommu_alloc_ctx(iommu->context_map,
+						  0, iommu->ncb);
+		if (IS_ERR_VALUE(master->num)) {
+			ret = -ENODEV;
+			goto fail;
+		}
+
+		config_mids(iommu, master);
+		__program_context(iommu->base, master->num, priv);
+		__disable_clocks(iommu);
+		list_add(&iommu->dom_node, &priv->list_attached);
 	}
 
 fail:
@@ -460,14 +463,16 @@ static int msm_iommu_identity_attach(struct iommu_domain *identity_domain,
 
 	spin_lock_irqsave(&msm_iommu_lock, flags);
 	list_for_each_entry(iommu, &priv->list_attached, dom_node) {
+		master = find_master_for_dev(iommu, dev);
+		if (!master)
+			continue;
+
 		ret = __enable_clocks(iommu);
 		if (ret)
 			goto fail;
 
-		list_for_each_entry(master, &iommu->ctx_list, list) {
-			msm_iommu_free_ctx(iommu->context_map, master->num);
-			__reset_context(iommu->base, master->num);
-		}
+		msm_iommu_free_ctx(iommu->context_map, master->num);
+		__reset_context(iommu->base, master->num);
 		__disable_clocks(iommu);
 	}
 fail:

-- 
2.47.3

