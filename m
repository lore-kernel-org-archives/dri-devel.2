Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11884606A698
	for <dri-devel@archiver.kernel.org>; Fri, 18 Dec 2026 23:06:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=OcsE3ABA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=BWu9TclE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7A44C10E462;
	Fri, 18 Dec 2026 23:05:58 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 999BE10E0A4
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:47 +0000 (UTC)
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIJa5EI1557840
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=bT7ES1MmkJ0g9g/vh+N6rK
 FZf8cn+qIg6vlfxbvFfHI=; b=OcsE3ABASg4Var/fkY1EyHv4t37qoVH3NiHn5Z
 qpG9B7ZSB9fiyQ42iGM0GLUfsRzblpNRwXFEBk32LuzE/6Mwrreadd/PCPoD0S7h
 ka9bY9fTtvz6P9yDdfld3UfnQyAxQg7IRFtno9e5J7UNGcYJWVI9A3VHbcc5/JfU
 WIbLislMlHEzJLf/Fl5K8MklXWb1WH9oirWYGr5lUpME1QJFdiQ2r4EH15U4UEGK
 FcLMgHS7v5GF76sI0fGBAnLQT3ZMyRcW0IpdkAdq4gekVpi9vAieDhnUcWizCtK1
 OY1MMmmCjF6e4cNksBOteWzDb3WGjupkuHwNOT+CFDyd1Sjg==
Received: from mail-vs1-f71.google.com (mail-vs1-f71.google.com
 [209.85.217.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnb4r0kfs-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 23:05:46 +0000 (GMT)
Received: by mail-vs1-f71.google.com with SMTP id
 ada2fe7eead31-7dd7bfcf3e1so271497137.0
 for <dri-devel@lists.freedesktop.org>; Fri, 18 Dec 2026 15:05:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797635146; x=1798239946;
 darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=bT7ES1MmkJ0g9g/vh+N6rKFZf8cn+qIg6vlfxbvFfHI=;
 b=BWu9TclEdzm9IYWCo1Hm29zuoJjlh60mnKAiMroR2efHnrs8Pl83luWYJU4oy7VR5c
 8orHnpHBxxUajMuKZ8GMXMt+1d7SVzr2mFo7M2Ecw8C3mvocdYUqAmM/xKm8OAUOG+Zy
 /OQGSG8gvpA7xF7t0M2KlJMU2C8O0Sqv4eEGq60YHPLGQxaGmiDPLWBXAb3/YIRpBOwv
 OQX3MgZLW6lpD5+KHR4fyyY9hY9JUd1CYHo1hGIYFTfaI7VdZmch9Bsy1uykxNZt+2hH
 WSPz2KpqWwDfR9lsr3cY5AbRPRTc4zUU7lXlrMc/CIVa5jS54ZwAomAzzwfyOJGPZX24
 qIvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797635146; x=1798239946;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=bT7ES1MmkJ0g9g/vh+N6rKFZf8cn+qIg6vlfxbvFfHI=;
 b=1FQ58v7E8r5TIG3Pk2TuQRkkw24SpEMPMiF7XfbWGxSiSNH0F2wc0I2ZSi3+LxCOZx
 muCEVD6yLs8k8qIErPmX5X45/qGo3hw+Dvf286G4Ki4WKLIkxJWvgldAX5YEJFPNNmZ8
 Fx8+qOx0nPXhSRhiJ119c5Tbb/yAbkc7LEXfGnapHWVpPyhpU1iDHYnB/yvs7B8Yaeo8
 E8cx5UgCElvg184v9J3Lq4hZLyf4BXQE2xfoL+dC3ghs3EA/MNa3yAkcKN0ZPmSaMNGf
 AHOf89K2GRX6dY8ByOJhnBagexCMkA+AeZlwKCOio9j8ozSo1FKSeGxeJxYxSAZm3rpy
 F62Q==
X-Forwarded-Encrypted: i=1;
 AL+hErFj0ghNFT6cGYC+87KC49l9pasxOCDV5pResIhtDbsmKkiP8TSCgFV2iRs4RMU6UG/FOzyzO/3Sh7U=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFLh+Z/5hmQLfQfZtNLVJSvdIjbObpElNnl0YpcdTxSKCU0wki/
 0XbXYfWdxSRXVCOd4/lI3G8Bo07v6ro2+UfL6L0Mwm4MXzLprKiTgcS6oIUHhGpOwAF3dXut1yA
 Oo4u+t+2FBNdTfLFCvKH+doCs+LD80CbEFMEw63JKgAZ6VWAVOMrgzIIrpAadfrAJZdFE1fQ=
X-Gm-Gg: AZFdTZfzsdrcpw+b1g1wcBvyP1V7495STmO7gSxY6uBUpbvrN9uU7tmT/I6i/AcOcWA
 QkTPUiYi4yCGiXXlGKiPpTIMGIXC3RPEd5UdwV/3aws1Jt1Tn4WyQDzYIlNmp1TMjgw+RmeG8qC
 /Iyc8pXoFEK+93V2cqsvZap/85g3TNyWx6Y++16Etg61E2sNVgDZr+PdbKXg8XPenoG5BP2mCZ1
 MJ5ghjSgUtYkJj6tBVJsaif8WrAop0Ta77dXMlsn+aBDwsyxhUNtQVKAqM3YiC1x8STHMTgA7fl
 ksMKdwFCwX0Q7Wzh+yBAbJ0kG/XQuCpyqputmYByrkuwsi+eNAnoB7YSvh+mCaUZIWg6Mc4YfEv
 Tk3uIajiYlCu2ObpIfpbM+vSny1ts/WH3GGW0vW+CVGWL/wKB+ziKn3V44QBYd8YIt06KbXrcbb
 R9MLdoDgGYEQt0BBPPF8chR237tXXFM09UeDyb91aw598Q5Pk1axYxBbuWBkf/DF3qK2YX+Dqz
X-Received: by 2002:a05:6102:2d04:b0:7dd:7bc2:d00a with SMTP id
 ada2fe7eead31-7dd90976fbdmr58574137.31.1797635145626; 
 Fri, 18 Dec 2026 15:05:45 -0800 (PST)
X-Received: by 2002:a05:6102:2d04:b0:7dd:7bc2:d00a with SMTP id
 ada2fe7eead31-7dd90976fbdmr58510137.31.1797635145041; 
 Fri, 18 Dec 2026 15:05:45 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c57e9b867fsm15498e87.21.2026.12.18.15.05.42
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 18 Dec 2026 15:05:42 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v16 00/70] Qualcomm CPR3/CPR4/CPRh support for MSM8996,
 MSM8998 and SDM630/660
Date: Sat, 19 Dec 2026 01:04:44 +0200
Message-Id: <20261219-cpr3-gfx-v16-0-1c47a84870e3@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAA+8JWsC/y2N2w6CMBBEf4Xss03a0gL6K4aH7rLFmnCxBUNC+
 Her+HgmZ2Z2SBwDJ7gVO0R+hxSmMYOqLgXQw409i9DlALTUlWy0ETTHUvR+E4xMaG3n0VjI+hz
 Zh+23dW9PTis+mZZv/29Efq35ZDk1QJdY0DQMYbkVhqlCaiQRK1saz1K7TkkvS+VMfbUaa+e9q
 6E9jg+WtDTTuQAAAA==
X-Change-ID: 20260824-cpr3-gfx-ebecb55dfb45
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
 AngeloGioacchino Del Regno <angelogioacchino.delregno@somainline.org>,
 AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>,
 Konrad Dybcio <konradybcio@kernel.org>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=14574;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=E5lrQ9vnFjY/skziJM3ZdxDMrWbNqBw8/B5FLmnrr9E=;
 b=owGbwMvMwMXYbdNlx6SpcZXxtFoSQ7bqHin+rStuJVwTcbpgtVvX9tb6fvVJD1nfv1khvC/l1
 Ue70MrrnYzGLAyMXAyyYoosPgUtU2M2JYd92DG1HmYQKxPIFAYuTgGYyOtwDoamJ6wR4qz/O6Ne
 fdnV5S6VUPfm+tqDkcfPr1IRthR2tTwd0cqSn90rfIttxqLLacHWlQ8cGewK9nu+kPNVZhHcaXu
 9tu/Klcd3+yfvTuw4/mTyD4WXvey93NOi0uvc96V1XF/ytyVbZUfKwqi/356kMrwz9mCY5+pQ2j
 qrNKHwANP9ronaseuSmWW/modNDS0W2/bZNEkp4fTjneWLHxo6PUouOfFqnlou58ziR7OusT4Ts
 S7Wl3L+skokWTTj7cW9nsITGbp2H1rxOmHprcDIBf0cbklO6c2ztJUOuV+R1o68W3DhetW/5Z4B
 Z5lk4h7YqarLay+5ZyZ+tTPsxFwJB+/FrkzlV321QyNaAQ==
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfX7/JAP9cMk00O
 olcSq/kbHC8+xlEzdgTPzwgNnGR0qgZdWut37rLpXhjsMQx2tyZLzX1hUZU3f3zIxt6c/Rry1JU
 Lq30eeqH6wlEnoaZQCcoAYmID3oeh70=
X-Proofpoint-GUID: BLNfjVl7aHAukhPRlN35GBsesfJ7SGMP
X-Authority-Analysis: v=2.4 cv=VIVIDNPX c=1 sm=1 tr=0 ts=6b25bc4a cx=c_pps
 a=P2rfLEam3zuxRRdjJWA2cw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=VwQbUJbxAAAA:8
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=uImu_fKHLV_OK69PGaAA:9 a=QEXdDO2ut3YA:10
 a=ODZdjJIeia2B_SHc_B0f:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA5MiBTYWx0ZWRfXwo5V1gQj1Gqx
 lqc8pPraB5vmZV/o+mTkHxuMNNh5QPUp9hIyPjBxsdG34gw9BBTIVe5bu7FSz+3c9lOqpOfCUIs
 3XUIBLFlDLgBBrqzHLLXtJ6djygjaFISBrJEriJQkiBgfB8Cfs50LmVhRmLKZaoLLGUjqaghMCS
 TQGhT9TY0X1+DNzrnb6A48Dk+TS3hSpRltMZCScjPmHLJZyQhV0mUSICloIk+VEihCyiKlApLvB
 6ftHkh28e9+3S0BlGrlMrXYfxyWBHXWRLDtOefNYF7LNozN+roSfy6irvKDkTkmz7WMKIjBzHJ7
 Q/+IqS4vQ2qPS0OwOOnnghIlaVN7onB5IVavFP27/AODElnw6wxR/JYH2bHcbkj4L/b7G7d9iOE
 7WCwzmp2VoJOPk6Qpc7syEbEwsqtt4IhSqYcIP56PsgbFAO72XLQzXspE84ejoT1Z17kyeuN8KI
 22Q/dtnCMnqCLp+SF2A==
X-Proofpoint-ORIG-GUID: BLNfjVl7aHAukhPRlN35GBsesfJ7SGMP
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

The CPU and GPU rails of MSM8996, MSM8998 and SDM630/660 are factory
characterised, but upstream ignores those fuses. The rails run at
board-fixed voltages chosen to be safe for the worst part, or, on
MSM8998 and SDM630/660, the CPUs never leave the frequency the
bootloader left, because nothing programs the OSM and the CPRh it
depends on. Boards cope on their own: db820c pins VDD_APCC at 980 mV,
Sony Tone pins VDD_GFX at 1015 mV "to avoid random crashes", and the
SDM660 GPU OPPs above 266 MHz are commented out to keep it from hanging
under load.

This is a continuation of the CPR3/CPR4/CPRh series last posted by
Konrad as v15 [1]. The review there asked for less in one driver, so
instead of a single CPR3+ driver covering every generation, there is a
driver per controller, all built on cpr-common:

- cprh: the CPR-Hardened controller of MSM8998 and SDM630/660, which
  runs its closed loop in hardware for the OSM. The OSM programming is
  split out of qcom-cpufreq-hw into qcom-cpufreq-osm, which builds the
  lookup table from the OPPs and the CPRh corners instead of DT tables.
- cpr3-gfx: the GPU rail of MSM8996, MSM8996Pro and MSM8998, open loop
  first, then the software closed loop, aging compensation and the fused
  closed-loop offsets.
- cpr4-gfx: on SDM630/660 the GPU runs from CX through a head switch,
  so the GFX CPR only switches the memory accelerator around the CX
  levels.
- cpr3-cpu: the shared CPU and CBF rail of MSM8996 and MSM8996Pro, with
  the cluster LDOs and aging compensation.

The corner voltages, quotients and adjustments follow the vendor
drivers and their per-SoC tables. Per-OPP DT properties can only
describe one speed bin, so those tables live in the drivers and the DT
only carries the corners and the fuses.

The A5xx GPU gets the GX, rail and MX power domains, with the corner
and MX votes in its OPP table, and the MSM8996 CPUs and CBF vote their
CPR corners. The drivers keep working with existing device trees: the
GPU keeps its single power domain and fixed rail, and the MSM8996 CPUs
keep cpufreq without a CPR domain. The GFX CPR requires a vdd supply,
so the DT patch adding it wires the rail on every board at once.

A few core fixes came out of this work: a regulator that fails to
register leaves its supply notifier behind, stepped voltage changes
fail their last step, and genpd cannot drop a vote translated through
required-opps. The SAW and SPM fixes found along the way are sent
separately.

Tested on db820c (APQ8096 v3.1), Open-Q 835 HDK (APQ8098) and IFC6560
(SDA660): CPU frequency scaling across the CPR corners, GPU rendering
with kmscube and glmark2, and boots at every intermediate DT state of
the series as well as with the unmodified device trees. MSM8996Pro CPU
scaling has only run on the APQ8096SG db820c of the drm/ci farm, and
the MSM8996Pro GFX closed loop has not been tested on hardware.

The patches are grouped by the tree that takes them, fixes first and
bindings before the code: drm/msm (1-4), regulator (5-9), mfd (10), qcom
soc (11), clk (12-13), pmdomain (14-46), cpufreq (47-52) and qcom DT
(53-70).

The drm/msm, regulator, mfd, qcom soc and clk groups have no
dependencies and can be applied on their own. Three groups need patches
from another tree:
- pmdomain: the CPR drivers call qcom_smem_get_soc_version(), added by
  patch 11. It could go through the pmdomain tree with an ack, or come
  from an immutable branch.
- cpufreq: the OSM driver (49-50) includes <soc/qcom/cpr.h>, added by
  the CPRh driver (32), so it needs the pmdomain group first, through an
  ack or a later release. Patches 47, 48, 51 and 52 do not depend on it.
- qcom DT: the MSM8996 boards use the regulator mode constants added by
  patch 7, and the GPU, CPU and CBF nodes need the CPR drivers at
  runtime: without them the GPU, and with it the display, never probes
  and the MSM8996 cpufreq never binds. The DT should land with the
  drivers or after them.
The drivers themselves work with the existing device trees, so the
driver groups can land in any order.

[1] https://lore.kernel.org/lkml/20240708-topic-cpr3h-v15-0-5bc8b8936489@linaro.org/

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v16:
- Split the CPR3+ driver: CPRh only in cprh.c, new cpr3-gfx, cpr4-gfx
  and cpr3-cpu drivers, with the software closed loop, the corner
  arithmetic and the aging measurement shared in cpr-common.
- Moved the MSM8998/SDM630/660 OSM programming to qcom-cpufreq-osm,
  programmed once at probe, LUT derived from the OPPs and CPRh corners,
  filtered by speed bin.
- Added SDM630 and SDM660 CPRh and OSM support.
- Added the GFX CPR for MSM8996, MSM8996Pro, MSM8998 and SDM630/660 and
  the MSM8996/MSM8996Pro CPU CPR3 with the cluster LDO driver.
- Followed the vendor corner calculations and tables; dropped
  qcom,opp-fuse-level and the DT OSM parameters, and with it the
  opp-v2-qcom-level binding changes.
- One binding patch per device, covering all SoCs.
- Added the A5xx GPU power domains and speed bin maps, the MSM8996 CPU
  and CBF CPR votes and the DT for all boards.
- Added the regulator and genpd fixes.
- Added the A5xx resume power-down fix, the cpufreq-dt blocklist for
  SDM630/660, the MSM8998 CPU cooling maps and the MSM8996Pro GPU speed
  bin fuse; grouped the patches by tree.
- CPRh: per-corner voltage limits and per-speed-bin fmax and reference
  voltages, as in the vendor tables.
- Bindings: SoC compatibles only, SDM660 GFX falls back to SDM630;
  dropped the bare qcom,cpr3 and qcom,cpr4 and the qcom,cprh fallback.
- The CPR drivers are not removable; OSM gets the CPRh data from
  cprh_init_corners() instead of the genpd device drvdata.
- Link to v15: https://lore.kernel.org/lkml/20240708-topic-cpr3h-v15-0-5bc8b8936489@linaro.org/

---
AngeloGioacchino Del Regno (9):
      dt-bindings: soc: qcom: cpr3: add the CPRh controllers
      pmdomain: qcom: cpr: Move common functions to new file
      pmdomain: qcom: cpr-common: Add support for flat fuse adjustment
      pmdomain: qcom: cpr-common: Add threads support
      pmdomain: qcom: Add a driver for CPR-Hardened
      cpufreq: qcom-hw: Add kerneldoc to some functions
      cpufreq: qcom: Add CPRh aware OSM driver for MSM8998
      arm64: dts: qcom: msm8998: Configure CPRh
      arm64: dts: qcom: msm8998: Configure SAWs and cpufreq_hw

Dmitry Baryshkov (58):
      drm/msm/a5xx: power the GPU down again when its resume fails
      dt-bindings: display: msm: gpu: describe the A5xx GX and rail power domains
      drm/msm/a5xx: support the GX and rail power domains
      drm/msm/a5xx: map the A508, A509 and A512 speed bin fuses
      regulator: core: drop the supply event forwarding when registration fails
      regulator: core: don't fail the last step of a stepped voltage change
      regulator: dt-bindings: qcom,spmi: document the regulator modes
      regulator: dt-bindings: add the MSM8996 Kryo CPU cluster LDO
      regulator: add a driver for the MSM8996 Kryo CPU cluster LDO
      dt-bindings: mfd: syscon: add the MSM8996 APCC global block
      soc: qcom: smem: add a helper to read the SoC version
      dt-bindings: clock: qcom,msm8996-cbf: describe the CPR power domain
      clk: qcom: clk-cbf-8996: vote the CPU rail level of the fabric rate
      pmdomain: core: don't translate a dropped vote to the parent
      dt-bindings: soc: qcom: cpr3: add the GFX CPR controllers
      dt-bindings: soc: qcom: cpr3: add the MSM8996 CPU CPR3 controller
      pmdomain: qcom: cpr: Constify the ACC register sequences
      pmdomain: qcom: cpr-common: Make the quotient fuse optional
      pmdomain: qcom: cpr-common: look the frequency up in the consumer's speed bin
      pmdomain: qcom: cpr-common: read quotient offsets split across two cells
      pmdomain: qcom: cpr-common: keep the fused voltage before rounding
      pmdomain: qcom: add the CPR3 register map
      pmdomain: qcom: cpr-common: add the corner arithmetic helpers
      pmdomain: qcom: cpr-common: add the CPR3 software closed loop
      pmdomain: qcom: cpr-common: add the corner threshold restriction
      pmdomain: qcom: cpr-common: add the CPR3 aging measurement
      pmdomain: qcom: cprh: add SDM660 support
      pmdomain: qcom: cpr3-gfx: Add MSM8996 GFX CPR3 driver
      pmdomain: qcom: cpr3-gfx: Implement closed-loop voltage control
      pmdomain: qcom: cpr3-gfx: compensate for silicon aging
      pmdomain: qcom: cpr3-gfx: apply the MSM8996 fused closed-loop offsets
      pmdomain: qcom: cpr3-gfx: run the closed loop on MSM8996Pro
      pmdomain: qcom: cpr3-gfx: add MSM8998 support
      pmdomain: qcom: cpr3-gfx: interpolate the MSM8996 open-loop voltages
      pmdomain: qcom: add the SDM630 GFX CPR4 driver
      pmdomain: qcom: add the MSM8996 CPU CPR3 driver
      pmdomain: qcom: cpr3-cpu: run the CPU clusters from their LDOs
      pmdomain: qcom: cpr3-cpu: add MSM8996Pro support
      pmdomain: qcom: cpr3-cpu: compensate for silicon aging
      cpufreq: qcom-osm: add SDM630 and SDM660 support
      cpufreq: blocklist SDM630 and SDM660 in cpufreq-dt-platdev
      cpufreq: qcom-nvmem: attach the MSM8996 CPUs to their CPR domain
      dt-bindings: arm: qcom: move the OnePlus 3T to the MSM8996 Pro list
      arm64: dts: qcom: msm8996-oneplus3t: use the MSM8996 Pro SoC description
      arm64: dts: qcom: msm8996pro: read the GPU speed bin from its own fuse
      arm64: dts: qcom: sdm660: don't merge the SDM630 GPU OPPs into the SDM660 table
      arm64: dts: qcom: sdm660: use the SDM660 GPU bandwidth
      arm64: dts: qcom: apq8096sg-db820c: raise the GPU rail limit
      arm64: dts: qcom: msm8996: Add and wire the GFX CPR3 node
      arm64: dts: qcom: msm8996: scale the CPU rail through the CPR3
      arm64: dts: qcom: msm8996: add CPU cooling maps
      arm64: dts: qcom: msm8996pro: scale the CPU rail through the CPR3
      arm64: dts: qcom: msm8998: add CPU cooling maps
      arm64: dts: qcom: msm8998: wire up the GFX CPR
      arm64: dts: qcom: sdm630: add the L2 SAWs
      arm64: dts: qcom: sdm630/660: enable CPU frequency scaling
      arm64: dts: qcom: sdm630: add CPU cooling maps
      arm64: dts: qcom: sdm630: scale the GPU rail through the GFX CPR

Konrad Dybcio (3):
      pmdomain: qcom: cpr: Use u64 for frequency
      MAINTAINERS: Include new Qualcomm CPR drivers in the file list
      dt-bindings: cpufreq: Add MSM8998 and SDM630/SDM660 CPUFREQ HW

 Documentation/devicetree/bindings/arm/qcom.yaml    |    2 +-
 .../bindings/clock/qcom,msm8996-cbf.yaml           |   13 +
 .../bindings/cpufreq/qcom,msm8998-cpufreq-hw.yaml  |  149 ++
 .../devicetree/bindings/display/msm/gpu.yaml       |   41 +-
 Documentation/devicetree/bindings/mfd/syscon.yaml  |    1 +
 .../bindings/regulator/qcom,msm8996-kryo-ldo.yaml  |   50 +
 .../bindings/regulator/qcom,spmi-regulator.yaml    |   13 +
 .../devicetree/bindings/soc/qcom/qcom,cpr3.yaml    |  694 ++++++
 MAINTAINERS                                        |   10 +-
 arch/arm64/boot/dts/qcom/apq8096-db820c.dtsi       |   32 +-
 arch/arm64/boot/dts/qcom/apq8096-ifc6640.dts       |   49 +
 arch/arm64/boot/dts/qcom/apq8096sg-db820c.dts      |    4 +
 arch/arm64/boot/dts/qcom/msm8996-mtp.dts           |   44 +
 .../boot/dts/qcom/msm8996-oneplus-common.dtsi      |   28 +-
 arch/arm64/boot/dts/qcom/msm8996-oneplus3.dts      |    1 +
 arch/arm64/boot/dts/qcom/msm8996-oneplus3t.dts     |    3 +-
 .../boot/dts/qcom/msm8996-sony-xperia-tone.dtsi    |   26 +-
 .../arm64/boot/dts/qcom/msm8996-xiaomi-common.dtsi |   21 +
 arch/arm64/boot/dts/qcom/msm8996.dtsi              |  939 +++++++-
 .../boot/dts/qcom/msm8996pro-xiaomi-natrium.dts    |    4 +
 arch/arm64/boot/dts/qcom/msm8996pro.dtsi           |  431 ++++
 arch/arm64/boot/dts/qcom/msm8998-clamshell.dtsi    |    4 +
 arch/arm64/boot/dts/qcom/msm8998-fxtec-pro1.dts    |    4 +
 arch/arm64/boot/dts/qcom/msm8998-mtp.dts           |    4 +
 .../boot/dts/qcom/msm8998-oneplus-common.dtsi      |    5 +
 .../boot/dts/qcom/msm8998-sony-xperia-yoshino.dtsi |    4 +
 arch/arm64/boot/dts/qcom/msm8998-xiaomi-sagit.dts  |    4 +
 arch/arm64/boot/dts/qcom/msm8998.dtsi              | 1052 +++++++-
 arch/arm64/boot/dts/qcom/sdm630.dtsi               |  795 +++++-
 arch/arm64/boot/dts/qcom/sdm660.dtsi               |  358 ++-
 drivers/clk/qcom/clk-cbf-8996.c                    |  127 +
 drivers/cpufreq/Kconfig.arm                        |   16 +
 drivers/cpufreq/Makefile                           |    1 +
 drivers/cpufreq/cpufreq-dt-platdev.c               |    4 +
 drivers/cpufreq/qcom-cpufreq-hw.c                  |   55 +
 drivers/cpufreq/qcom-cpufreq-nvmem.c               |   20 +-
 drivers/cpufreq/qcom-cpufreq-osm.c                 | 1509 ++++++++++++
 drivers/gpu/drm/msm/adreno/a5xx_catalog.c          |   24 +
 drivers/gpu/drm/msm/adreno/a5xx_gpu.c              |  107 +-
 drivers/gpu/drm/msm/adreno/a5xx_gpu.h              |    2 +
 drivers/pmdomain/core.c                            |    9 +
 drivers/pmdomain/qcom/Kconfig                      |   76 +
 drivers/pmdomain/qcom/Makefile                     |    5 +
 drivers/pmdomain/qcom/cpr-common.c                 |  823 +++++++
 drivers/pmdomain/qcom/cpr-common.h                 |  254 ++
 drivers/pmdomain/qcom/cpr.c                        |  409 +---
 drivers/pmdomain/qcom/cpr3-cpu.c                   | 2531 ++++++++++++++++++++
 drivers/pmdomain/qcom/cpr3-gfx.c                   | 1903 +++++++++++++++
 drivers/pmdomain/qcom/cpr3-regs.h                  |  100 +
 drivers/pmdomain/qcom/cpr4-gfx.c                   |  136 ++
 drivers/pmdomain/qcom/cprh.c                       | 2364 ++++++++++++++++++
 drivers/regulator/Kconfig                          |   13 +
 drivers/regulator/Makefile                         |    1 +
 drivers/regulator/core.c                           |   14 +-
 drivers/regulator/qcom-kryo-ldo.c                  |  213 ++
 drivers/soc/qcom/smem.c                            |   23 +
 .../dt-bindings/regulator/qcom,spmi-regulator.h    |   13 +
 include/linux/soc/qcom/smem.h                      |    1 +
 include/soc/qcom/cpr.h                             |   33 +
 59 files changed, 15096 insertions(+), 475 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20260824-cpr3-gfx-ebecb55dfb45

Best regards,
--  
With best wishes
Dmitry

