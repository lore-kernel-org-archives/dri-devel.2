Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4922C606A334
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BflPAd9O;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=g4cdp6iG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9FB8B10F12D;
	Sat, 12 Dec 2026 23:18:08 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E78510F105
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:39 +0000 (UTC)
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaQ584138268
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=; b=BflPAd9Om65/T06f
 tyMHIR8mjT7K59i0a2MZLDNBFEHPgCVvl8Y6QhPJaRJsd+RKaGCw+LsnaIxHe7PX
 6QfJME8w4JUL6Ch824wIqrzJcqfk0t7rYMqEVBDtShJKMeJ8bbCJQG5SrRcXI/KU
 4adyNf4SqBCpC895jBskNandsBw4IKBNqbSSyi4V1b9J9LgdRhZnQAfRVEBonU4Z
 VQd0BoNabkCzJI5qM+ezfqL8qWDctfBU77w3LyS2IMkNFeiJiuZI9QgkCcHnPVSa
 OgO27hW1nsn0wHV8J/dXJSmWjf7dJ3nSMcbS5A/qH+iQxTnDquyXj79Bc6p1+BFt
 +Qe/iw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyj31kxj-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:38 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-94975041698so299410085a.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117458; x=1797722258;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
 b=g4cdp6iGHjuSTcCnLxNocu/ZNBcG1PSp2GJwy5dshFnAAhGr0AVTLBgoMw5ZkKmQAc
 oP+HKJZKyfKSB0Ux1P48NNiIDNZU9e5dCbrO9zkkIft58YlsspUyMhwB84UKM/tGfmje
 gAhFmYm6yWMpUQCfxz2SR9o+wbBZAYki9XEwtArgCF5nmd39VwDkuVYn5g8BQ4ox9kWW
 wAJUITVMcF5lu+tNDKEI2XPUqJt+tOq39SAZPfl2suy6+fEu1Fusuwx851MOuwz0WUsR
 FohZOaCzp0DN9EAsbVhoc0rAJ8pfDeKMlZybFrnAOdTomxC/xJFjhlcfPTtLF1Iweweu
 YdbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117458; x=1797722258;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=tvC/T5+bBtXqd9lre9DUaRXUOJz7vpHELHiMibnqTjk=;
 b=lyRNlRbibU6HAPEBHCwsm8kAO6q4JoPYsTkVbx7gJ29TFniH7ADf1zoF/A0CFZx4oT
 fqhi7S/Ry/e4gl4X/slTWaooM85BAkUEBxbbPA82GrCL6IgglbowLDk7uduPtAnTK6P8
 fy+N7GqCkJfeyJki8fR30ArDmtOGLx2OHRGVzf8E+BwgkUVB3lwknueFt2qOCrbA1tzS
 MIY3Nt6awT+QjMkYEWcR5uJtG0NAWm6XLytAjiMlOfm7P+gi0w9vwmGU3FeIEoN2/AIA
 TLQuiGzoEKwi7BIFuNfmyC4OMkxigk800iMFNLYdfvoGNCzTVMOSchINsQkCzxtw8h+f
 Rqzg==
X-Forwarded-Encrypted: i=1;
 AL+hErH1n+2dVtFnWB6e6jtFN18GEK4AyXbCCayxnhcRe2r1Eb4B4dNq+O0QkpLb8S9VtDXj5nGwQI8Ha4o=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9HAh/fUdiLsEVy9jB7+vioNSa+5FLZv7v71t/1nvj45CHboivX
 6KM1TNFEJKM80WiNt/vbwMS4gKD5KOI35IBTXtNbxQLgtT4IZxKhVbLrccbW0a+vi2eB9YBi5F9
 dqzEv1G08c0Gmj1348XidOybtYTJtlyJcQZVxsMSLP7Z6m4bMABJM8srJZdK5cK1juV7u+l4=
X-Gm-Gg: AZFdTZcEh2r3NNL/M/1DcX1UV6kgyhNSziwvBcoNU9wDHTdsw1IgiR8CrZR6rpQoUJf
 /7UBEm1hi9vliWJ2iSwLu//8FnHO5aJiVThG19UMaUlLPpWApLnGmx+M2TMmXqSFCCebHmGlw60
 aEBvY37g82KqPlFiH5U3x4bqHhtNN8UyMoknwWQbrGAZ9kBVY6+ZbpNTJ5U9Dyy+AHcrnXZnu1V
 LOk7Kpyc8X1JmkwNXq85teoM+OA6BD1BEK3InQrBsXWNgWyhPgF2dtT3AhRml+M6H4uwdiIxvs8
 vJEBMCM4NRjzH6GZou1d/yjY2qquXsbNWlFgiDOo2WGlxFxA1CCx/zKXtEHpgEuu67fMpkmh2GI
 Y4zhIRtycvGM1QxmGlj9w2zhXL2oWADURD9n8YRJzMhS7uU66XYlkhUsFe/fhGFIbjSGNU/jn17
 j2pq8dkfmO1Anyo8G0q81KrRQNSwgkSGARsFTAk6s3k1LmxXgh8YSWgN+IZUkIFg==
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id
 af79cd13be357-94af86ad47amr611474085a.5.1797117458082; 
 Sat, 12 Dec 2026 15:17:38 -0800 (PST)
X-Received: by 2002:a05:620a:4689:b0:949:698f:8beb with SMTP id
 af79cd13be357-94af86ad47amr611472185a.5.1797117457673; 
 Sat, 12 Dec 2026 15:17:37 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:36 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: robin.clark@oss.qualcomm.com, Dmitry Baryshkov <lumag@kernel.org>,
 Burke Cates <burke.cates@gmail.com>
Cc: Abhinav Kumar <abhinav.kumar@linux.dev>,
 Yongxing Mou <yongxing.mou@oss.qualcomm.com>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Xilin Wu <sophon@radxa.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-kernel@vger.kernel.org, regressions@lists.linux.dev
Subject: Re: [PATCH] drm/msm/dp: skip the link teardown after a failed enable
Date: Sun, 13 Dec 2026 01:17:26 +0200
Message-ID: <179711279305.3092400.592821803679941005.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261104072048.3486286-1-burke.cates@gmail.com>
References: <20261104072048.3486286-1-burke.cates@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: Jwd8YtVpsyFKtJqqm0W_KiUElqZRxUiW
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX2/QfcJLsoRMX
 A4RS7rjRaUalSKdvE4cGYautRAwNWkQYakV+/4thMAFUEij1fgxyXqISi22AiHUBCHDND/Xon5X
 rlIs4d1HKifxWnTt/B+Q5wq43QYJOrGj0wuSMQkbfyOwEkpDIEMmNaJq5yH71PuBeEf3VKPPZHY
 JT8hLmQy0VEsgJ+h5HzQHhe0Z2AF98V32A1KiY6NHLObWXN+Maw6YBsISJSTx7PsY7tZOKwBcll
 8WTDg7sO17pFyWAChqTV24fcSvjFEYXllXxOWaaPPlaT6bVd9qNyTSEswBixuiwqqtoiZ0StYwL
 npj0kObUtUeeT6t2zar2TNp9h53Av1opgt0bS5J9Csc4aaOwbG0nZkUF6DcLqMygo3VxVin7f5e
 Ku1ncYq/AmzTofyKp8O5leWT6b1QScH9+NSir6O+xfOK0k9oEgqeAphM4sQKEDfg4kLeVSNWxRt
 GluN+f5sADR7CkKPleg==
X-Authority-Analysis: v=2.4 cv=M4HYuCws c=1 sm=1 tr=0 ts=6b1dd612 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=e5mUnYsNAAAA:8
 a=M-c3rn-6vUrDj3x2vqEA:9 a=QEXdDO2ut3YA:10 a=PEH46H7Ffwr30OY-TuGO:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX23rPwiDRzMz5
 8pS7UfHAVtivjRumx4I0IsH9XjQNuJKvUDjEjjdNG0vVfDzfOiOVGoEJBQcWm4cQZ8rXUOeWy2i
 pd/z8RcHSpqFfH4BHi0scV1ChrT66h4=
X-Proofpoint-ORIG-GUID: Jwd8YtVpsyFKtJqqm0W_KiUElqZRxUiW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 malwarescore=0 priorityscore=1501 phishscore=0
 adultscore=0 impostorscore=0 suspectscore=0 clxscore=1015 bulkscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120092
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

On Tue, 03 Nov 2026 23:20:48 -0800, Burke Cates wrote:
> Commit 1bda647ce61b ("drm/msm/dp: move link-level teardown from
> display_disable to display_unprepare") moved msm_dp_ctrl_off_link() and
> the PHY exit into msm_dp_display_unprepare(). Unlike
> msm_dp_display_disable(), that function does not check power_on.
> 
> When link training fails, msm_dp_ctrl_on_link() has already turned the
> link clocks and the PHY off, and .atomic_enable() returns with power_on
> still false. The next disable now runs msm_dp_ctrl_off_link() anyway,
> which writes REG_DP_MAINLINK_CTRL and pulses DP_SW_RESET with the link
> clocks off. On an ASUS Zenbook A16 (Glymur, eDP) the SoC then resets.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/dp: skip the link teardown after a failed enable
      https://gitlab.freedesktop.org/lumag/msm/-/commit/190629f1cdcd

Best regards,
-- 
With best wishes
Dmitry


