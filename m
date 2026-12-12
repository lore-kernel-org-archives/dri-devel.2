Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED22E606A686
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:17:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=e5mNcgul;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kEFJ2Px1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C81110F113;
	Sat, 12 Dec 2026 23:17:45 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 92A2F10F109
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:31 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCKYIVh2483682
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=; b=e5mNcgulnoUc+dHA
 cNO6TZTf2q+rqFujiwlDh1GcU8VbBjKrNTbuUYwwKtQ69gzXgIR+XUEDgGUivlCB
 ftVk9N+jgQjQSj+15ivCsrDp/IXb7MtIEVEhF6alEd4M8zIckf6EPJn9Y35OfpWt
 yXd+w9x0e8tlMVUtpCjylmVy3ajI3g1sH1uSie0UCdWjQmvdMH8c1aOFi7WtlKdb
 ZTz1X/kul+rDw+68RBaMbPR22KR/ZZI6g7pgwBve2HKO3PvhCtWy7EjmbN7ya9cV
 7WY4nrbVfa2UGamqhYo6k5uhKxNBvJSKTMqdwEsZNZDPpgaPLpfa2JZVXP9Tx4Jb
 MBqw7A==
Received: from mail-qt1-f200.google.com (mail-qt1-f200.google.com
 [209.85.160.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyjq1m9n-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:31 +0000 (GMT)
Received: by mail-qt1-f200.google.com with SMTP id
 d75a77b69052e-55e8d663d7aso69050371cf.0
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117450; x=1797722250;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=;
 b=kEFJ2Px1ldvnQJtx8opQo7Pt0JV/7yaLkOj1KHLm8MTPsoZrNMvdK4lxb/QzqibGAW
 pVKtZ1B6yRoteY0MfQpHwnz8Qz6ZJnrwt02FHIlCgPphBt0esiUUnYlaaJK7AwB102DG
 xusEDEuj1/u3gI1vI0ZX1V2tjEhhpvEDH2ECG4UyLxEkjnECR5AT6g3PAG7vMfrQjH2c
 b98QklFbRg6lMr49obFAc6E33sbhpIabHjZE/rRQTRzoYwdk1WwVfa3Ek5TXrKbMsPHs
 kGqn96lT7N1HqyhW/z8QzSOWbWWSSS6AcG1XhhD30ZwLWU2Z0quh3q5xfObHWH9rvJB+
 VLQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117450; x=1797722250;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=EHGuq0sttPczsEbXY+C2V29clZKfMhHPEfDbrIIoBVM=;
 b=ZhP53CTOONmRbX/pnj/5A51u1jxFcp0uNKGqFDe3cLX6QiydhFBtJZ+mEwmXT8/PRs
 XdGopJKsWS7sjrCELdP153jc6gES0EO4fI9ng4Bonk6GQeQsXXglG8SgAratxk8dTwLh
 dsw2eCtw1NmvpaeEUMfDL6J9emZqahXrGlMR1faKPm0mt5TskiNMs6+LSV/nlAVHx4TJ
 +wAtGa9OqmK6zQSfJgAjyTC50AMOkD4o2keVTksUbz1jDCIh77CcI5Rh1fS2aDuXnXgl
 8RHTLTkV28fqcjP0BJnumu+c2xKV+qm1147aLKACwFA9oi9Z9zKqXO9FKrm+hokD68AF
 I9WA==
X-Forwarded-Encrypted: i=1;
 AL+hErH5sf+zHJ7GoJSBbMatRDcWXorOLzoLVQ3EQtBswet4Vn6nPMlBnX4Q0utLQJv9REv44qz1PUoBXW8=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+4NpHOL+rRD/Q+xmghOZn2RZ7gk1LR8/DXXwhUzCgEEgvnydDK
 k3tMcstjR254Gphq790kgXf1eOjCybbFb2OXE1STxhue6a7t/e2Ow77gs7eKft5ltPqLMkuMEzh
 D/zsjUpd/OJ7lUS9Tl0QLoq2Z+XJ/YIYJFg1dCkT1Nb224SYN71/xDn9IKf/atC9TnQ1rhwA=
X-Gm-Gg: AZFdTZcQiZfm71+q3GKjwfe9HEh5AmtQXxO2a3FxPbVpVLwSfQrkCfBqm0pckqqGBTG
 C9A5MbtSH0xsYoBSOw3MBUbM+8dRCJtAG5o1NaA9MibbV/+pW0x0QRXh8Qu3KGgUVejZ0Fss2aU
 TL7vp9zxXocHhcPdun4GUJn/J2FT5pEqco8XBGejgs1J24xHyA2BEC+8E6+sO3QR6NTKtLEZ2c/
 xY5QaG3PzRdRSqii15ZrrqpMErhb/+WOnuS7Xpa9MaJd89hVcJ2g33b3wdBYwdtKSfgcRQbI2a6
 s17mQyv3w5kj5dSFKchkP/Kdx+V9bRvr/rVXYlBZedKTEZCLOLUKQDmq29GTsmpa/c6pCbJ6orE
 OnCUBDKNJxxk16SKdJtMpzEGmqL6GcVTnRsXHiNSXYDFEp09uFawWgQ/QJ263WiruMGJBNs7Zz+
 lWAcuv5tGx74inaKf/SWr7stpy5IwjB/xn+NcGrQlryzGaQ+b0bVyjpVMMBshTBQ==
X-Received: by 2002:a05:622a:a881:b0:55c:f5a5:3902 with SMTP id
 d75a77b69052e-55eab5f0879mr38140781cf.71.1797117450105; 
 Sat, 12 Dec 2026 15:17:30 -0800 (PST)
X-Received: by 2002:a05:622a:a881:b0:55c:f5a5:3902 with SMTP id
 d75a77b69052e-55eab5f0879mr38140491cf.71.1797117449623; 
 Sat, 12 Dec 2026 15:17:29 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:28 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Arina Kharlamova <arina.kharlamova@mbzuai.ac.ae>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org
Subject: Re: [PATCH] drm/msm/hdmi: Do not put runtime PM in detect_reg() when
 resume fails
Date: Sun, 13 Dec 2026 01:17:23 +0200
Message-ID: <179711279308.3092400.16885640491441365050.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
References: <20261129-s2p-c04-v1-1-3eeebb302b72@mbzuai.ac.ae>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX0i4WgEkrcm+3
 +hE0BRdv/LT5dZEKbmxX81NAw+MZrOqdIAFec7mYVxmM/TWEMJse9srZPSyVyS0aVqZfeODMXAc
 zUV3nU88AeJZ1LCLOyFrmINXJKFa6T82kwirZmAxifeKUrMJWb7cXByEg1o4pJ0bH1NOGqBn9tO
 W7tcGvlln3aP7jVXp8hN7zK7/Ts1T2DQmGyqPmlItyq3VvTqYz3tBEQVTYZS9BPrzwlHAfmg8up
 lNTPRMswc2QNOiTVisDkwY+SlrNyIjK8ttT1IQMLhrUiI/zJPRTIB/0U6sVwsOr91Pas/QLLkRi
 kDufES6WWeoUuPiU7q1ImMf5IR3uIHGmH+jPrUiyIxPl77XNueLg7Hrjagqu1pY4ETdFjQBQKUJ
 3igxYxQ6R+daPw027olPSYWTVRJ2YTCOJatT4EeKJxHyV0A4ov5EsX8u0qj9E70MJnpkraheuJf
 ir0d8D7rkgH4QuytJXQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX1u/KVF04cSUK
 CfmXPjEpNgel+zkNhgYvIhUraP4YfaRMGld/d978n6XxQlkJUS26nDSLwassgpNMTcO83pFeJMF
 LOgVk24lJpKDv0uRXKvGFNJA5weeYes=
X-Authority-Analysis: v=2.4 cv=MMz1C8Zl c=1 sm=1 tr=0 ts=6b1dd60b cx=c_pps
 a=JbAStetqSzwMeJznSMzCyw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22 a=e5mUnYsNAAAA:8
 a=zUFaLUPGn2b__EvcGCMA:9 a=QEXdDO2ut3YA:10 a=uxP6HrT_eTzRwkO_Te1X:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: fEBw3POH9shuNILuyJvhJ6hawHbw5VBn
X-Proofpoint-GUID: fEBw3POH9shuNILuyJvhJ6hawHbw5VBn
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 suspectscore=0 spamscore=0 malwarescore=0 adultscore=0 impostorscore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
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

On Sun, 29 Nov 2026 11:26:23 +0400, Arina Kharlamova wrote:
> detect_reg() jumps to the out label when pm_runtime_resume_and_get()
> fails and then calls pm_runtime_put(). The failed call did not take a
> usage count, so this drops a reference owned by someone else, or warns
> about an underflow.
> 
> Only read the status register and drop the reference when the resume
> succeeded.
> 
> [...]

Applied to msm-next, thanks!

[1/1] drm/msm/hdmi: Do not put runtime PM in detect_reg() when resume fails
      https://gitlab.freedesktop.org/lumag/msm/-/commit/fcd2b606f91c

Best regards,
-- 
With best wishes
Dmitry


