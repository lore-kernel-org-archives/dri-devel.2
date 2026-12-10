Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 898F4606A31A
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 13:22:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TXj/gejB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RkR3cIJi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E4232112ABA;
	Thu, 10 Dec 2026 13:22:19 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 03E36112AC5
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:07 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAC7xOF3135541
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=; b=TXj/gejBxfcvmH3q
 hHSSAF7mVDH6cPChD1BwmkP6fl//B9NjOCgY7Lt1bnZ/UH6flaNeZnxGv7njt/V+
 BU7Xniw6PUwZaSuYXvZRnXlYKtdwK2geqJlj871CpiU1jbozfQx616hCoZrX2Arz
 5vDFvfkFt1qKGWl0g0aHbCBqagpHq529YoSgFLa3tC8FUNJxUDUW7HW6pqZrZLT6
 ayJhX4jiAhB9DCOJE5SgzMRI5EGfGX3rZNbjFwlm0RE36F5ij+g5YpGlPeFxA4vA
 xnzG2DBp6PRLG76j81na3jztI9VVt9qln+6DWqkRVKD2knmTGDbLXeX5yTfp3Yg3
 41W68g==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com
 [209.85.160.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfb524ahk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 13:22:06 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id
 d75a77b69052e-55d846fd50aso52616111cf.0
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 05:22:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796908926; x=1797513726;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
 b=RkR3cIJi7aME7jKTVgOIeOUfZiRQKk/han/vvVDdz0iDbEEZ5fI2xvuxu3ICiAdf/T
 1QhxbMayATjlWM4M2EskoceR3rvpK1qZ4AXczBjIke5XaVXE1DUJ6zHwkJISPz/ApqPo
 RyvW3Nqn8qd4nxrFUOzI+BYgaRHX3ZU1VVWmz8D4yplSKPpcp2sHFf6db1G1/yZPxD4v
 3MTxldlHzFFS6hkHzWnCYSswgGeMbBdzE89ewG4aa8gwdHeYL6lD2hQ9WRIMF99CSGaV
 rWsedZ7wUIFmWtNmovAtei70bIRcdvkVs+RiMqK+POa4ap2p6f7nVfU/cH3EmR1J+C+t
 7qyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796908926; x=1797513726;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=82v6ZXWfNbQDlZAzLswpiKDs7nj6eO4/rKPI+mtbbZ8=;
 b=2QTUFsWYLLOSTp8/kogqGMKRiiqxUFgyhv2KyqvFYsh+OHczB0D13Gc1QqcSDF3zlx
 tBD0f7p9JbMGk7FxOMB1YpLGnWpwEu6jPRk+so+dPD1P5436eNQyM337gy9nT5pHA1eU
 erV60z6R6lkgLmNbvWMi5XKCq9wIEY1Dvp0UGjkjpqJ9zVppUFCWc0fFKYcFCAeEojoN
 LY1oJtKv5q8zc/lKLcLB5oPQKtGwsfYrEKGVB0t98k6Wo0sbXs/J57zM7H6W1OtJAHnt
 3r5aLkAbRXzk966GTqlitQAryNVdqbPg8gBErh98LWqD1x9Wnt2m1sZ5IvjpNe5xyJEG
 ooIQ==
X-Forwarded-Encrypted: i=1;
 AL+hErH2LzYjGYvviJ/mL6XQclZFiIKeAiveIean1+4GMmJxn2EK1znzztyMjKx8763f4f3YuRh7F6HO2Us=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+6mIH/RYvksMPJfK7WuWQ7MBWPGV+l/m16QaNc/4RlzUG2DT/Y
 PdKuxC4rLO8M9dQgxoKtvNhLp4FESIvqfWGEGz6dsgn6Nk0+lYdohLrK0XI0gP7XshrCn5ezHyr
 tIeT+Ct7l9IQ9IWYrvEf2kmteV5MgF67GW9Tnno92eHVTeFWRr2ExWGLaBxBdXw/U+Gmn8fSkck
 y9yfM=
X-Gm-Gg: AZFdTZfr+4bTGvd5cERNSu73pj/VAqCrXXSQVU2cf/NSBdJJZHFAzd+iRbb9rRsstgt
 gga707xcgluxwG4apeMvGRwIxPgfmzA+yObwKwarGZFWVFCaQ1XCHNUrDojk0jTAGek6Hq4x62O
 SmE+rJz0HMmdbZuPIX3M+MKl/H7gsyTarMAP6k84Kl8bjBiTVS3kOdXflpJY8VY3cAXh3Mst/1v
 YVMkCo9gsOqljNgoe8Nbojv2asE9qo1gpLI8jgn0Dd0OAiBepjYIr7AosqU/xrUkUqrGvrnfNiU
 1ZVJfzSeiDjjQMwkNIlzWw8PvdnzZoIZkue18Ttc+AlFY4P0ymgwzpZgWG3L6o3T+kwnUIuwwW3
 eR5llOLwwrVUobOAjFfj7ICzB7JjXGiwc2S+hoPsXSMJLIwpFLmvI2plNBNyCDj3n/kDLrd2ZHs
 Hr38jHeHzGsd72x4iFMvMuIxyNHAW3ob8eQuZgZh+xc+DL90tc3e/wN+7r0RNcdA==
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id
 d75a77b69052e-55e7d8fccdemr93022891cf.5.1796908926387; 
 Thu, 10 Dec 2026 05:22:06 -0800 (PST)
X-Received: by 2002:a05:622a:1794:b0:533:340e:7483 with SMTP id
 d75a77b69052e-55e7d8fccdemr93022411cf.5.1796908925930; 
 Thu, 10 Dec 2026 05:22:05 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b045865132sm12370581fa.27.2026.12.10.05.22.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 10 Dec 2026 05:22:04 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 15:21:57 +0200
Subject: [PATCH 2/2] arm64: dts: qcom: sdm845: Describe the SLPI fastrpc
 compute banks
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261210-sdm845-slpi-v1-2-b6060bab638a@oss.qualcomm.com>
References: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
In-Reply-To: <20261210-sdm845-slpi-v1-0-b6060bab638a@oss.qualcomm.com>
To: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1702;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=keZlkyyD+oUVmoeNXe+ZQxJHVwnpYkuVqcX4Va0Ct5o=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrGqd4l1y8m7lXeo0sznY2SXhEO4j+vFoH7cR8D
 IvXjNctypCJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCaxqneAAKCRCLPIo+Aiko
 1WzdB/4iJnIdGcU2DYqg/Z0asrJewQxC2YTgkh7Zg5qnhBw2UhSvGu8lYQUIj/cXewVble5Q7eD
 cZb/m5uUgr8XngIXI0jgHUAAu+GLyTzS75L94hzqMtbtaKCAxY+fYl0B+/9h22TBZWsOyLvVehW
 aEkg7fJFM8TQp6miWajWQhzwfEoSgKxePcVbWvFUr0NcxHCyGQxJm9ky/Ehl9YOGV/Lsdq6CikT
 1UivSDyyFBr+5VsPwRl9FwVRsHZ/iFB2itYej4fZdjUdTPNMdLihKBBqDxN0clrrxnSLq2eevmD
 dulIlWXJmYo1G709RvWZ1gsIjre8//hFBMEI3h15AZKXgU24
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: 7Td0eKIped5VC6bwstiPqO3B_7XJDumv
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXzhwu1VR2hbHl
 a0F5GtHYvXEdBNaNIikSyZOmjR+AMTF9HgfZy5N6R4F/jorrtiw05U04Fj1NSTKn21oA0EAwbbz
 dVRY6pb5Ag8gkDFBzfFt3bYsugkHip0GfwS5+03SJet7qamle3Xlg3P3h7E5kdGJ9kasqn30TsJ
 A2Faeyy2epZteTrIZjKgoum4gfwEtfggIKNKZboJGWo/8wBJ3MWXD27ZAUMYnZKy0hMrX2eYqw3
 OzUg3vd5Ck0YY55IutMTlIiftAWXi7mbEm68Kp5SDcUz6ARfwRUNon8ZT66y7ZCTiBdLOI8fiue
 cj6eSBytCu0uTQm3d/pWuUD2oQc5nJvqoWKYc/Zek664yoDm7RmRYivTO+Y6uxNc0GvKtO4IPZy
 1k8u8j7fa4lNMKRDOsI6/j1+aX0F3+bvxIvS8yxAPXIhI454p641tHMlQf6U6mIoeS3K3iwY+li
 n4vzWERwx+mdhW4JbXA==
X-Proofpoint-ORIG-GUID: 7Td0eKIped5VC6bwstiPqO3B_7XJDumv
X-Authority-Analysis: v=2.4 cv=GZSCDgXL c=1 sm=1 tr=0 ts=6b1aa77e cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=kCfvZJGldO2mi53t-5YA:9 a=QEXdDO2ut3YA:10 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1MyBTYWx0ZWRfXxHop6OjbMipn
 ESncqYnFD7bPN69ScPNA+KZG8tEWWxxI+rYVT+r0ujXJrSchz5OPoxHXJYwg0EqH9ReRYOjYGb0
 fMqxQbpIr4uW5Gf9a6gFoLWo7HBb0Wg=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 malwarescore=0 spamscore=0
 clxscore=1015 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612100053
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

The SLPI fastrpc node has a single compute bank with session ID 0 and
no iommus, so its sessions go out on the SLPI's default stream 0x7a0.
That stream is owned by the hypervisor and only reaches memory assigned
to SSC_Q6: any buffer outside the fastrpc reserved pool is a fatal SMMU
fault that resets the SoC.

The SLPI has compute banks on streams 0x7a1-0x7a3, selected by session
IDs 1-3, the same layout as later SoCs. Describe them instead.

This depends on the fastrpc driver placing SDM845 SLPI session buffers
in their session ID window.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Depends on patch 1 ("misc: fastrpc: Place SDM845 SLPI session buffers in
their SID window"). Please merge this only after it has landed.
---
 arch/arm64/boot/dts/qcom/sdm845.dtsi | 17 +++++++++++++++--
 1 file changed, 15 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/boot/dts/qcom/sdm845.dtsi b/arch/arm64/boot/dts/qcom/sdm845.dtsi
index 97897dd1ecf8..f08ec998da3f 100644
--- a/arch/arm64/boot/dts/qcom/sdm845.dtsi
+++ b/arch/arm64/boot/dts/qcom/sdm845.dtsi
@@ -3525,9 +3525,22 @@ fastrpc {
 					#address-cells = <1>;
 					#size-cells = <0>;
 
-					compute-cb@0 {
+					compute-cb@1 {
 						compatible = "qcom,fastrpc-compute-cb";
-						reg = <0>;
+						reg = <1>;
+						iommus = <&apps_smmu 0x7a1 0x0>;
+					};
+
+					compute-cb@2 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <2>;
+						iommus = <&apps_smmu 0x7a2 0x0>;
+					};
+
+					compute-cb@3 {
+						compatible = "qcom,fastrpc-compute-cb";
+						reg = <3>;
+						iommus = <&apps_smmu 0x7a3 0x0>;
 					};
 				};
 			};

-- 
2.47.3

