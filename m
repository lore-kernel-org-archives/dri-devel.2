Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18AF7606A32D
	for <dri-devel@archiver.kernel.org>; Sat, 12 Dec 2026 23:18:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AxcfcFi9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GYlHV9cR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 35D5010F12A;
	Sat, 12 Dec 2026 23:18:19 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8FCFA10F121
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:43 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BCIaTaH864591
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=; b=AxcfcFi9t+P5NKMD
 BUhZCSWM85LHLLyLxJgK7Dp7Y3c45otmHYmKPS3JRaMao0ox0zm5LPOKWKG0MRb2
 BEztybU47IWmVnT68S/1aTuDzwbqzIehd2MUgJsXXQH59l8E9Yx85/Wxj+tP22zm
 EzmVN3PTPs4ML8FpnPNfjUm5xyKNN4mf0feDd28tIPmpAoQnwomr8Eoe2ny8F0zV
 uOaKONDzM9ZiIW5BTKMOcI+bleKu8QnqkZrXKAepyE+1fSHAwKmE89erCv7vqxyK
 +YHxC27kWgWGdo6DH7Sov5KnyCaK3nsuZdyi6bPmuoVhhF4lEUV0QQWlxrDEPHq3
 yXvT9g==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgykv9ma8-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 23:17:43 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-53639e47be2so40141761cf.3
 for <dri-devel@lists.freedesktop.org>; Sat, 12 Dec 2026 15:17:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797117462; x=1797722262;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
 b=GYlHV9cR7NTt8Fiz+MWD+g6KUndF9plx/sHwjjC+bpdVnXGAFN0ffiLtkub416cF8J
 BLterTP1Ry8bXmisQMVYVQTyvMc874JnoN2BkYXgxsNfphg99l/khlyo+RZM4Cy+MZhP
 fsXFbcsRWHbNYD/ZxixK6q0lCEBZajrhPjfP+zmvMaNZB8Wklow5PRjCe47nOd7bqLsO
 bC/pFTlsVRmneR66vhm5a2nfWQ5Eue1HRj01zyf5XQoGQCpCmov5NCDN2P/r7QADvKpT
 bgCmMeSSyP0is0s2wZwkWTEXLUa+HMd7RED7IvtPlZYCp5/nEviHSjIesHcFS8s+3ooS
 8hFA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797117462; x=1797722262;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=sBFnhBmyKIXQK9xArrl9ySWPf+HD0imkm8qj4BYYNg8=;
 b=OS3dgGE/u/B47/ms1uuKgE87eUwwhFKYmIWfkj1MJgRU29QAVp8JTFj3Oq1ow6Sof7
 j37wFQ4KJ8fBGVMb+taW1rwX5zdK+1ILofrHhMEEWutX7BGAOmxZK5J1XCX4Z9IM5Ysv
 wL+DI15PKpfChpcVvE4daSD0G1B0D+NTBOcEBnDwEPiP8DuM1VCtXv5okiktEdE6BwCK
 tr3ppW3nQv5m7N2kEgEu102sskfz6AK5cz1ULm+Hyw10aIAUPrH9rdMHIYifLaz3vRbx
 oozqddB6kUI7rszC0Ds2wG4xFDW67cfEtrjoe/C6IzJXZ0B+/TFdh0j1WaB3XTPGyIcL
 97FQ==
X-Forwarded-Encrypted: i=1;
 AL+hErG3RU8hacJqsq0YKHNUdxQhLoG0IZP86EhQhXx4PO2DCTZwdCGsiE+rOq+5mx4NQxUxe0muh/mya2M=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z/NX8RxY/4xyZY6DcnyHC6mNps8wXVxTcH31JWVZsEqPVn2h3Ca
 7iLHG2CO9CHobn8Jymdba51r01HIp2hHnzwiDuWOzhedjG8Fazxm9S31zmB9q6H1JtQAoGZyv+S
 MJsQNKHZp6iVlWMwfyIFXqE5lKt+iEqI81h8FLVpwiqDqhs00biPnIt1XxPVeRPtjh632iJo=
X-Gm-Gg: AZFdTZcIAYIejVHdMIGGP19hrGUMonvEsDVBsKSMNzT6w8bs2B9mXr6ViOQNgoStE7A
 sV4pWTNyGxK/vag+uvm8eP+ZU8pUGlPD0XmB2QR+QoNtbHrKEMuRDUGGEm92m8AZDNS8MSF0MSH
 /nUkjV7rrfgWB7e+BH+8wkKXKvYrvYYIvRYSc6A4Ao36Y0qvqC0oErG6MlY1wANH8Ktgr6LbP1S
 Q/RBiyRQdVj0SOLfRn8kUFZRV7hkJJObkWMn+YRSjn+SVaOtMF5tSmxf82jRMgoAYaiJenOB8Uf
 famoXyzmNcKg/NDcL/Zdw3Kc35ggPYaJRCFNbi7tgHw/2V2IzF84fZzV6ykeHDALGzFqkaUCCLH
 zyOGqEDK8+Wz0hbxvameXH6Ai7FWmWepWYFoTWnru+J/ZNR/ieAIlxucrUBhfJqievNNg4869lV
 tbCmf8L00z2gFF3yACFXATFzUmYztWp5fSY2cpPMQXW0DctC7xMU3Erh4s5GN/ZQ==
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id
 d75a77b69052e-55eab59009emr33602431cf.30.1797117462003; 
 Sat, 12 Dec 2026 15:17:42 -0800 (PST)
X-Received: by 2002:a05:622a:5c6:b0:536:780e:8f48 with SMTP id
 d75a77b69052e-55eab59009emr33602241cf.30.1797117461643; 
 Sat, 12 Dec 2026 15:17:41 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c51afaaa36sm369124e87.43.2026.12.12.15.17.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 15:17:39 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Rob Clark <robin.clark@oss.qualcomm.com>,
 Dmitry Baryshkov <lumag@kernel.org>,
 Abhinav Kumar <abhinav.kumar@linux.dev>,
 Jessica Zhang <jesszhan0024@gmail.com>, Sean Paul <sean@poorly.run>,
 Marijn Suijten <marijn.suijten@somainline.org>,
 Jun Nie <jun.nie@linaro.org>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>,
 Vinod Polimera <quic_vpolimer@quicinc.com>,
 Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, dri-devel@lists.freedesktop.org,
 freedreno@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 0/5] drm/msm/dpu: enable quad-pipe for DSC and dual-DSI
 case
Date: Sun, 13 Dec 2026 01:17:27 +0200
Message-ID: <179711279341.3092400.16334801773121806356.b4-ty@b4>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
References: <20261003-dpu-quad-pipe-fixed-v1-0-6a6a00917b71@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfXyqkqwJL4NOqC
 rMxtuYiHdvsxD5cM5ezcHucKe8bS4SysdGapgY5ZScFML7TWP4bPNV4Ie4thvRO04fYlftHYK2/
 qrkhZYuFd1ay8R/0W/an9dRnzGhEIdw=
X-Authority-Analysis: v=2.4 cv=c/8+0h9l c=1 sm=1 tr=0 ts=6b1dd617 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=e5mUnYsNAAAA:8
 a=jdTPj7A-KAqFjlUyv7oA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
 a=Vxmtnl_E_bksehYqCbjh:22
X-Proofpoint-ORIG-GUID: vBRiJFhJicsMq7tiqrkeW93LX1ls_DP-
X-Proofpoint-GUID: vBRiJFhJicsMq7tiqrkeW93LX1ls_DP-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA5MiBTYWx0ZWRfX8maFvF9d0B83
 rZzDN84Jj3mfNbCbeMhVtDfDDUCBuF6vTgWuxOd1anX3f1uEBP8LB6A5NpakUfwZwab+HNo77f7
 +FEW+ArdPp4RD7LaKXPuVUG8g0Bf//Do5za7zKgOkbaBqkyOgEugVXXmOA1VayqPnC20K66I7cw
 SL+H6lOgxFmTMitTAv4B8+yGAwDByc4IysiZCP6Vrb5BcHNxLWsuaX+zhSjZb+KvODYlVaUNHl1
 PcR0u3DXtK7uA8o48NGnLNUrXFU7LhvKEeUq9vTfT37o6yZ1gQJwNnwrvt8C7Zs/TfwEZAGjIo0
 X7DEbAZXMRaGbV8Z/jH4adTJ873sA5YM7d97jvW5ui2C4clyS5rgi6OsY1gJW8UpsI4cC0Zy1uD
 kKlHAl7wxGrwD5rh0q6qmiAbjVGIwSHoPYy6lvcc6DgLui6MfxU5oz3L4hnUcXPJgktiF8jXGLn
 62cQFNVFA4ukEd1hFOw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0 spamscore=0
 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0 impostorscore=0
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

On Sat, 03 Oct 2026 03:02:58 +0300, Dmitry Baryshkov wrote:
> This feels bad, but I ended up picking Jun's last remaining patch and
> reworking it until it stopped producing issues in my hardware lab. This
> patchset is based on Jun's v21.
> 
> Jun thanks for your previous work.
> 
> 
> [...]

Applied to msm-next, thanks!

[1/5] drm/msm/dpu: don't flush a legacy CTL after its interface has stopped
      https://gitlab.freedesktop.org/lumag/msm/-/commit/2e1f5db7e841

Best regards,
-- 
With best wishes
Dmitry


