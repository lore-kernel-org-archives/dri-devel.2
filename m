Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEFDA606A325
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JFpYjcze;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R/l4Ie5d
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D49510F126;
	Sat, 12 Dec 2026 23:18:16 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B61AC10F105
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:53 +0000 (UTC)
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaW022773734
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=; b=JFpYjczeyZz/DOkU
 K5bJZCgdMmgs4hYCxbvQDq3Fz9PUo8zr++ZIvdojV7iHAKxCR414Cc6TV21VgvHt
 EPQmWGnKkPWGy35exudIaB6mf3FzvzSgEVeC+6tSnOmCWH6Fnmq105g4w3OHcKal
 ck98JW7Ps2J8uKzOK6xqgTg2hbfY1jLFWraw5dxbVqL2uowx+wefPsibKvmTQcuM
 KYJPw45UspxOluOq36fw090fD7vWXq7lAzrymNoachIouMmYGjDPLV5Xunf5Op8g
 hhyuq4gYUQ1NftUmOMVDvQh0Nls+UbIz16qVn8wbQjfdXNPKpEBS9GdZfKBFHxr8
 01dknw==
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfqsm2k-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:53 +0000 (GMT)
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-92109408212so39305316d6.1
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117472; x=1797722272;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
 b=R/l4Ie5dAEyLIh/NiBRWZM19gQdvCFNIxJTjyRz7yHa56BcpFT81tO+y1RZZEtVS2p
 bUQusWhxsHjQMZ+gKe7PpD4Zx998bmdZs4R/ezv7PPE32U+Zhsnw07SbDnK7MhYkXmMt
 /o36rlJa9/2YqXEf5gPpN+G1H2youE9FOCmwpEB9KhoKfFDaMxEGgwUBN+fXCq8p5Lkr
 pzlARzByTHMY3owl2foAEpI/iHRIv9o1b8hbIQNfMXbd20NZrwmL6PtZk6xRZS/miTDb
 SCIzrAxkN4zXlvMAR4g5n1cmhjkFnCbJ+QYKhp9vVKWRRITY8FxJrhGOyRxSrEWFOobv
 rUnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117472; x=1797722272;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=dZr4G2AZt0QlYs7ohPrjNHLV4tbc6BZspCycqHJHisI=;
 b=hBMR9cG+aSDIL5o8ctUeCgV7EWauljT57eFrkK7hcamDm2zNrb6Ms7XRH9louIQZgq
 r+w9f1OLSuHZXTDc2zc8vh3PRBn7vJD/FtA5hyDBVBXJ052MuTJKZKmI7AXtbQZhoih0
 kveRGWpiHrzMx1TIXLNTqUygsTHZW2hPIZ27nFafAx5enhequZXLNh+TI8/zd1E0yK32
 yfjEXjsgOwmihNtA5Kr8D5kVF2ZYh0+JoPL5HPTj8q58N5EsROgm+L9Y+pLlmAsDQixn
 h4jqcatWLyFtDzw3udR1AHLLTpFuq5Adhs6BhArJlL2RCCDG1t8SvDgiSI/K/l8gjd/m
 gVDQ==
X-Forwarded-Encrypted: i=1;
 AL+hErEifBlMuW1smp/+Dw15gMGdEIb6mhuL/Lp9H9aSXGcYVCukgmWltzvgW7Uuh/MhDbDnZ4N+sU/9+7c=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8eJata7JQRyyVRwC9mL9WRzEWnayhn5Am12Tc0KKNySzzTYZdz
 2NxoowNuYd15OWnsKHJRWjvfAYzbirepBp3cvlDJ+ovEj+7PFrsS9ccXKv9VT7UqyfuvuwWdNtJ
 ESdDl0m7Ile8vQsPXttKEojUOfm91cY4N1N5z5uJi/T063GubP8rRIecCvriWpkGBDZ8ZkFc=
X-Gm-Gg: AZFdTZeB6fNdNH3eDRu2bqFg+vp8tyUVtmXr8HLsvhCByokicNyl6aVvbvP24VGprvW
 qM899MyScdLTIZdEP2NT0unCzhjFHt+6gCjL47qA+2Y/u5Xix7geiM6sh8ikCsxJxX2oLGXhINA
 QbY8mr/PweyTqwDgwz04taNsDgawX7cbh7Fh8Mupsh5ZyuZw3+2qbUK2ctIvxNi8mWY8h5CrmRb
 ReoPwzENau9jJyR5zz2qbpFqdm8y/jXmRbvVosLXonNSDO9xBGRCVZwkIc+xgtxjr9fcC+tyraJ
 SDgiW1+5ab7L92a55odPzcEr862j6y2thzg5SvK+/Ju+/s3mA7j6y9LmY4UoBZ3/wxQlZkE9lou
 rIPFg1GYfmcH5+S0A7MnEIg4YX0/cvBxKn6pAf8ikTAAC926kqFg1eXagmKkuJOcH/UtXnN5NOu
 /EXIg56cJ37YgHWQTmwrvHlLNZuTPTxrDldVQBATNb6tHkl2VYHSebDgdwHNOvFQ==
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id
 d75a77b69052e-55ea9dcbbe7mr46060541cf.62.1797117472238; 
 Sat, 12 Dec 2026 15:17:52 -0800 (PST)
X-Received: by 2002:ac8:59c4:0:b0:53f:8b6e:5380 with SMTP id
 d75a77b69052e-55ea9dcbbe7mr46060101cf.62.1797117471729; 
 Sat, 12 Dec 2026 15:17:51 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.50
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:50 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: linux-arm-msm@vger.kernel.org,
 Jean-Francois Bobier <jean-francois.bobier@laposte.net>
Cc: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Xilin Wu <sophon@radxa.com>, Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
 Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
 Sumit Garg <sumit.garg@oss.qualcomm.com>, Saim Shujah <saimzst@gmail.com>,
 Shawn Guo <shengchao.guo@oss.qualcomm.com>,
 Geert Uytterhoeven <geert+renesas@glider.be>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/3] drm/msm/dp: fix dead link-training fallback on Type-C
 boards
Date: Sun, 13 Dec 2026 01:17:31 +0200
Message-ID: <179711279328.3092400.8749445110410623209.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
References: <20261005131432.22840-1-jean-francois.bobier@laposte.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: zJfRj40rP_EXekDAqaedPb-k551jbqQx
X-Proofpoint-ORIG-GUID: zJfRj40rP_EXekDAqaedPb-k551jbqQx
X-Authority-Analysis: v=2.4 cv=Yuya1IYX c=1 sm=1 tr=0 ts=6b1dd621 cx=c_pps
 a=7E5Bxpl4vBhpaufnMqZlrw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=e5mUnYsNAAAA:8
 a=ACWI2y4SnR8zVu6jafIA:9 a=QEXdDO2ut3YA:10 a=pJ04lnu7RYOZP9TFuWaZ:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX/luBeSh0xbEf
 iZpjsSetNE+7ylS2kNlDdEZVYgDb3Cv+2hW/m83JprBQAQxyE9qHsIJR6dtobpLbV6cGu7Y1aSm
 PpHMdZN8b2DWWC/G+JxgnZEEHMhb8tc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0g1VA5gS05D6
 CU/zGRfnilU7ORw2o/xM6IizneWhUGQnZu8u8VzXULuO8hciaLLFhXNmz294ytxhRrMMN4Dynkg
 qx462ds3prwc2Of0vFUF+jcxndZmC2AgdpiIErnAFTrbh2PZTBpJeRQCJfKODSs6vIkNhjp1fP3
 trSpXDpHBYezFxoNYyZNNb4w6p8gqeIQytRAToFkpeqktszKZk+I3nnoeduWpKKqFrDFiX0sfdl
 3GURmCXv1rRuktuurISJGYwU+QqiPDvjrugK3UWNJoREzHgxunU9hO6XC3lOcMj1lwbiTdWfWGs
 fMKnBIdhtxZiaXG0oEXH0+ZK0YQQie8b3yk/d6xCZRcTm44Tx1x59HVME/VTXlnNorEh9oVLqd/
 AX+Fr3BNHGeswoweZppDn8Vbauqb19C6b4uZBKmEMJZhfBlqk0iQynW3cnwkQ9P4yRyfFlt4YyX
 /N9mCtWUIlOUXArAMeg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 bulkscore=0 malwarescore=0 adultscore=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120092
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
X-Spam-Status: No, score=-9.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, 05 Oct 2026 15:14:29 +0200, Jean-Francois Bobier wrote:
> These three patches come out of bringing up external DisplayPort over
> USB-C on a OnePlus 8T (SM8250, msm DP driver). They are not
> device-specific: all three are bugs in code paths that run on every
> Type-C DP board using this driver, which today includes the Snapdragon
> X Elite (x1e80100) laptops as well as phones.
> 
> Patch 1 matters most. The link-training rate/lane fallback in
> msm_dp_ctrl_setup_main_link() is dead code on every Type-C board, because
> its liveness check reads the DP controller's own HPD register, which
> never reflects a real signal when HPD arrives out of band through a
> drm_dp_hpd_bridge -- which is how every Type-C port gets its HPD. It is
> latent: fallback only runs when training fails at full rate, so a good
> cable never exercises it. Found with a cable whose lanes 2 and 3 never
> achieve clock recovery at any rate.
> 
> [...]

Applied to msm-next, thanks!

[1/3] drm/msm/dp: don't gate link-training fallback on the controller's HPD block
      https://gitlab.freedesktop.org/lumag/msm/-/commit/1356a1657bf6
[2/3] drm/msm/dp: don't log an expected link-training fallback as errors
      https://gitlab.freedesktop.org/lumag/msm/-/commit/ba77f0680ee1
[3/3] drm/msm/dp: validate modes against the trained link, not the sink's claim
      https://gitlab.freedesktop.org/lumag/msm/-/commit/d0fa875da621

Best regards,
-- 
With best wishes
Dmitry


