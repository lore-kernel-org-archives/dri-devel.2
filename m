Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19080606A31D
	for <dri-devel@archiver.kernel.org>; Thu, 17 Dec 2026 10:09:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=TaTZJPKH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=U1FNwDLi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 991CC112EE0;
	Thu, 17 Dec 2026 10:09:35 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F385D112EDE
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:16 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BH7bmk71859725
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=; b=TaTZJPKHYViFAcWA
 fx8V0bfvriwcr2bNk2KD3HzyfCQLPy1en0bswD+2nMBQoKeoocFGjC0p6DcIkA7l
 +f0//qxQqNl6v2ZP+xGD0U0IULL+YYA0T1TIEl2gXy+VUvz7myYwmlmF3rm7dNhg
 Wf4Sqny48l2iLI4h3PDSer//YI1By9U5MQeNvqLBN3QQR8aO65ZOmXYeH6CuOEFA
 0RGWIwfJ2LxEQc4d6N479OrPo4OFjh4S9PCtDEZ3TQlJLLoDay4/V9OZV336IDwH
 caWZoab/prUsVrHoSF1EWC7VZv1CrmBEWOAHT14T4ck4Gs8KNvASDV3VBfe6D8Bb
 1DhtUA==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com
 [209.85.222.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm51cj3x5-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 10:09:16 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id
 af79cd13be357-949b0d3232fso103069385a.1
 for <dri-devel@lists.freedesktop.org>; Thu, 17 Dec 2026 02:09:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797502155; x=1798106955;
 darn=lists.freedesktop.org; 
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
 b=U1FNwDLi/MmfAZIe0DeMqT0znQnaGfynqC9WXSfKAvH7ogvqDf4PEikfRgNQfgnJIK
 1v3rXgD2ZnZ5tynJ2JotG8l4gJZ4XZykENplDiquGl1dx7/nLusRLQNoOO2MJ2vXnnt7
 pDXRUoGDBafuC3EoSm3LBZowrBD44lBXODhTfAw8jZBd+0LSru2VPZ0nANzxBG45VYoJ
 QFR1M5/GuwrGxeZeJHAiDBv3qyaJ5LcusZrYksviaMpL+6aS3FybDpOO4VfrjuRBBHTl
 inaCqhou+4Work0qJ94w89s2JfrgB2w1g3mMaXdZog713HzJVuOhRA8IpqYBAIxII1P2
 pzZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797502155; x=1798106955;
 h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
 :content-type:mime-version:subject:date:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sNta/UD3fzIBBw+ZuUY3mLCN/E8IODqbhbK8bqnXFNg=;
 b=q1LGJWjUh1pgCxcVGngq2Uo17/ywOHchV/y0Xeol1JjEkzASfrKoDCK9KqxrqQYnvY
 Il8tyfL79QqEhxdfo5998HjPzZZOyhnuiJ3z36tr+sNRpZZK5Lh9TFgmI33OZQQiW4YS
 4UyPdT+uJVa/EsZZKm5ymawT6UwiKt8F+PFo8Hyoi7XlgZOUAVF9u7egv8wKVnwhpYPo
 92BsAuk3GB+AV/76KTRBxwILk/b1S/gluUTSxO9wf3kpWwz1TMJ3VZE/6Yb972p3H4CA
 IM8//87icjCLY3GzuwY9PxwSWrcDuRrGVzbrveLBU6JY2Z6IigDkIxv35g7zEFYSQifO
 0TQg==
X-Forwarded-Encrypted: i=1;
 AL+hErF9E0Pb2GIJ/MsLPVO6Lxz69XvNVQ6Wc0wIf6UxJsVWLOHoEuhTfbSZirsxQr8ryOKaW+vzyGfUi68=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFo3XPm9gG9ewvL3yAxh3XHADZMbE/UsuUxbfYLzej8whd4bv7d
 oG42FAO6k8s4Y+lFyFLcSHC7irzx2ACylDmCA2Gjlel0+pw4Zn2eLc9YPeJdBBARZ976VHRf5pO
 sigxxWUSqihbpTo8Fu/eTHOsbkRxm7cdAg2C15MpwieP8dYJHVwlazTIJDiEVxbKx8hFIkOs=
X-Gm-Gg: AZFdTZeoRw0Pr4kiwnBJ2ChsgxY/bnkBdwX7SW6Pt72sBxQpbq+SpfL4EapTElYRzD3
 FCE7E4pHcPQAUIMWzOPaHdr/A0HodxJft41MfGP002d7xbXNiuqo94KfGs5tQZA9FnJRS9TDCfu
 6BVHk45IGyuiuFoPbCv0sdxdFfL3rhJ8eoMFV0YZR+D7Y/gBez69mNK7Yal9pp0npY0+OBPYqFv
 KDRZvgjpNhMlRHtL/1Lp5h+/aSoiq1q2J918DlqayAQj7soQNgX8cxmBXoWYv/f0UE1mic2qdaD
 XUBKldOfmpydYIsktZbpkfJyfL1pUH2gI3DONKF80EmIgm3ZJcUBMFZAxF5KRVGldhuerxExpFK
 QnEsslYY1EgFwjoX/9XYHH9Ydo4dm6SAWCRUXLtkXzJfyFgywAdWv5n/YiYcCsuYlUMcQkGxE7b
 EQ4CDDxlPIEMbj6WiOwG+GfRpRYM4nyM6THnwXfNZ59hyUMV2ps2Odv9LKAsMzaNEJAfENPKZf
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id
 af79cd13be357-94f12e8bb3emr137938285a.51.1797502155310; 
 Thu, 17 Dec 2026 02:09:15 -0800 (PST)
X-Received: by 2002:a05:620a:a90c:b0:94a:8f4c:7d97 with SMTP id
 af79cd13be357-94f12e8bb3emr137933985a.51.1797502154785; 
 Thu, 17 Dec 2026 02:09:14 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 38308e7fff4ca-3b9de3a15e7sm11926671fa.14.2026.12.17.02.09.13
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 17 Dec 2026 02:09:13 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 12:08:58 +0200
Subject: [PATCH v3 2/7] regulator: qcom-lcdb: limit short-circuit restarts
 to ten per second
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-sm8150-display-card-v3-2-19c16f1f2afe@oss.qualcomm.com>
References: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
In-Reply-To: <20261217-sm8150-display-card-v3-0-19c16f1f2afe@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Daniel Thompson <danielt@kernel.org>,
 Jingoo Han <jingoohan1@gmail.com>, Helge Deller <deller@gmx.de>,
 Kiran Gunda <quic_kgunda@quicinc.com>,
 Subbaraman Narayanamurthy <quic_subbaram@quicinc.com>,
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
 Bjorn Andersson <andersson@kernel.org>,
 Konrad Dybcio <konradybcio@kernel.org>,
 Abel Vesa <abelvesa@kernel.org>, Dmitry Baryshkov <lumag@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 linux-fbdev@vger.kernel.org, linux-kernel@vger.kernel.org,
 devicetree@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1683;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=QR0FVzKQMV0dTQMrfHh7slnqUNg1yE9mZKY3y2Y24fI=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrI7TB0iXo8dU4RzHq0z4yryOPTEJoZANAFM9lr
 ai910wEbl6JATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayO0wQAKCRCLPIo+Aiko
 1WDHB/9lEJ8qlYKbQzUtORc1aWSyDaFa9+aJpSXHdiK3sEsFdYZospfn8Bbz8+m4J8SmNPzNBYz
 3XkJLekm0njEdoak9rpNXbSco94DN9vXNTvQTBOtJY5LDeFx8ZRqTiOPyi2yCYFA+nzYKqhGGFn
 6ga9TxDYlEn2TRsMyg/TYIQcr9tAWyo8ljvphUa0OzJ3Dxizn/2mmoVIwKTxUbytaSBRQ5YQLbL
 bJR+4a1JdVtCX0XKi2Cn5UcDxUkT4r17EaslpwAnx5a3fGJJGs2t3KxchR0/ASU/e8OzjGrEBNn
 ukG6dsZhk7Q6D9BROln/MmDS6enJJs/R3G5lFWIL0PyEbH51
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX7X0SmcmT6/ST
 x8hDJD0v10siWX0eH30Xk1Sr2HQG1abk4iod+Bg7KXaAX9R6yoqbb/Q8YEdvzfNDY99XMzY1XZ0
 b0rd23mfQEOH6/Npvp9UbP0tdU2R16Q=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfX6HVAWTNfCYAA
 rls0buOaKucbxlailLaWRrI1akAIJgnVv5xdRi4dQP6/6YPqV7or4UgLcO3pdlNsGId2M/jFBAO
 BtDxqTcUPgWnmuu8Rh91KrTQk2y4+RabhKoK+fi6/SO5mTWvxxJ3ehsUEkA99wCmKU52D4RVZdS
 KKKVEGdO+3GUhwDS2lfTTO0STxp5O9JosJsJhackR/qDDj4CgT1TiaDHje3B5ytbTTeOgiVi2kM
 ZRxcvb5QaFqEUC4g7meZw8QEI4F1DFNC2xN5DzzldhBSAsyJRzdEPXD7hoKf+riR4MIuyA3KISn
 u2dV+7vDQNT0zNknataDY6lm8vy/NywrozYv0rqNfaoggHK9ojuwoCxLHxOpgTw8st+L0J68G6k
 wKK+W5noz+6rWiq/j/SKLC13uTkhclfBwHX1gipzWlK8OLdUVLKmYMFNLL2uQARrCyC+7D31tO/
 ev2v9PbDaG2F88dyZhA==
X-Proofpoint-ORIG-GUID: UwJgIS7mlVtm7QjZdEXKxZhzO2sUMOzh
X-Authority-Analysis: v=2.4 cv=IOCXmQvG c=1 sm=1 tr=0 ts=6b23b4cc cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=SDY1R_MP-aHvWO7LYdAA:9 a=QEXdDO2ut3YA:10 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-GUID: UwJgIS7mlVtm7QjZdEXKxZhzO2sUMOzh
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 malwarescore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040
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

The short-circuit handler is meant to restart the module up to ten
times within a second and keep the outputs off after that. However the
window start is moved to the time of every fault, so the handler only
looks at the gap since the previous fault: occasional faults coming
less than a second apart, e.g. one every 0.8s, never reset the counter
and eventually turn the outputs off for good. On top of that the limit
is checked with a '>' before the counter is incremented, allowing
eleven restarts.

Start the window at the first fault only and stop at ten restarts.

Fixes: be8c26474857 ("regulator: add Qualcomm LCDB driver")
Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 drivers/regulator/qcom-lcdb-regulator.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/regulator/qcom-lcdb-regulator.c b/drivers/regulator/qcom-lcdb-regulator.c
index bb2d4ee23ad5..f7731f4e7ba5 100644
--- a/drivers/regulator/qcom-lcdb-regulator.c
+++ b/drivers/regulator/qcom-lcdb-regulator.c
@@ -356,14 +356,14 @@ static bool qcom_lcdb_handle_sc(struct qcom_lcdb *lcdb)
 
 	if (ktime_us_delta(ktime_get(), lcdb->sc_time) > LCDB_SC_RESET_CNT_DLY_US) {
 		lcdb->sc_count = 0;
-	} else if (lcdb->sc_count > LCDB_SC_CNT_MAX) {
+		lcdb->sc_time = ktime_get();
+	} else if (lcdb->sc_count >= LCDB_SC_CNT_MAX) {
 		dev_err(lcdb->dev, "persistent short circuit, keeping the outputs off\n");
 		lcdb->sc_disabled = true;
 		return true;
 	}
 
 	lcdb->sc_count++;
-	lcdb->sc_time = ktime_get();
 
 	if (qcom_lcdb_module_enable(lcdb)) {
 		dev_err(lcdb->dev, "failed to recover from a short circuit\n");

-- 
2.47.3

