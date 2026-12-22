Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC69606A31A
	for <dri-devel@archiver.kernel.org>; Tue, 22 Dec 2026 01:38:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=lfe0O5iy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GeCuzdnZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ED3E510EF58;
	Tue, 22 Dec 2026 01:38:00 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DCB5F10EF58
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:37:49 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BM0ko2e1654372
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:37:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=JViktNUq7LeondKZ7GFCAdJW
 lAtJLg7OwFNPK02Epa4=; b=lfe0O5iycbrRqmYOBUGehcETxeUbDTRdzYfI1P+I
 ZcgesA98HL6Lxyi/b+82FwFard0tnx8Y7x+SZ4ntiyMuQ/goF0U9zdmcvnJBRxZ/
 u0zZ4GsE+gn+l6+k6qioPloybJrYmjYEIREGvZdGIoM2O54+b1BdGJ4g1g7fqxEz
 c8GL3hcT7ik2j+n+x4q1UDMnZc91mhHzsIRJfiEhkS491XzPBhyoOFvaNlJdJf1J
 kRDooGJtFjLNtERQEom8x36Wd9WmfZ8TX0Er9Vbimt6iNQkvKYwq80qxF0OtlY7N
 0GGZNslGxNUil5062HdTT/KQKHQKdgFtov9E7vPGssNnfA==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqaw6gtfk-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Tue, 22 Dec 2026 01:37:48 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-38ab6e9c69bso525027eec.0
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 17:37:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797903468; x=1798508268;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
 b=GeCuzdnZhi+eVt9VkexJZ44eobY3WESvBxx0Aom5x9aN/4qnGFCRQiuJJApfySRwsn
 fLoGkF0a5qV29+qsvkGW7MG54XTRpV+kxqMOX0fyGiQqs7FmnCRYLs7RfWBru9sozO2J
 HP6P/x9Y2QlprychYJnxZrkQ1dO9rqEa8Ppk/Pz0kBDMmJICykqvCXrMO9ILzX9KLcPp
 LjXWvJS7EHmY8OYqDF8ZPCajRiS+D34X5FS80/mjzHs6RQ2CC9wG4hTpYgA2RLToZqce
 taVbNRGwAbARJgULCUe+0vZPduaQWvA4xy8uL0Qh7FMl+rq+yp1pmVmOhR+1WcMruAaS
 Pdrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797903468; x=1798508268;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=JViktNUq7LeondKZ7GFCAdJWlAtJLg7OwFNPK02Epa4=;
 b=ejBUqoU5VUfSTsPVLEPRBFqVnpFTqhFq/6Yt4I0s2hnAjJXvl3K2fqNDmcUPTY2qBS
 zsOyhyzHg4DJd7ud1AJpRicR3Ysm5Jy5LfUXF4gmZKXXe4/rRHsV5cBi4xTYeAXcfQrm
 yd0Oh6uCVM4D9MikCMHHnRt80CFVOlD4cK3QfHTXRLF71rMDLjY+cnw3i7mfwy2be6S6
 ZAVwT1ceHrNb6C/FK4nWdzp/0Uv35GObUejlZeEgbetp3I0c/B1GGP2xMVlkS9l71Jqb
 NtfX6xlQ9FFyP7AgHqwhtc7CkAGWejjtgOqTsVQ+A1IP4dT/tJdMeHGTDYgqKOFgLTmW
 cbEw==
X-Forwarded-Encrypted: i=1;
 AL+hErGALDRQWB4B4iOhEDY+HmASJAHVcHgL/HTS9Ct7rGLSJ1mHBuOD00cKkB0Zyxg3/6qLiztPSHohibA=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uG0AQvs22gx+LwfRlYtTY0V+RGCcMzzihmWhk2Vk0LL2KrRRy7R
 6JDqKsQbSrvNfsBCirya2TeLz8do9wuSHd56YqZvoJijRvKTep3s/A8VtVhMiuBTo9PI3Hi5kDo
 oaJINRtPJzCD9QUuQZkpeNbQUvkgagjgBnggF4gB/hUtRNjeYd029cb5rucA9PLf4OR0ilhU=
X-Gm-Gg: AZFdTZdqg4nycudq1W4CQwxNbiFF+N44puA+ZvBnErsVeAqaap/MScOhojiTidb0plG
 c0vBEc3Uq3oY0QP4nlgIwJoRk5JwOFzqNZXNDN4ed3GNKSaq8+euX6hXfjRdLEx6yfrguKad+Zg
 igz3NQaPpUWKLk/LLMzHlwtzOtpzTToryBaQOWibNmkvNq579y3ztYK240r09RNQvxDhjh7EYzb
 VzjDxxv2wthkS5s/BW4xkE5Oam+xJ8OePYbfYdi16EqYLljQJkh8/BvBNEijAyAGJI7BL27km/+
 qPmCwLxhwl+vuGsCypW3Je9e9gKp4fGxbYKORU4meB8/dI/VDebR4JL63bjnVMTFnRhSe5JR321
 Ju403pBp5qyBQgYY3m352WMHy/ibDdiKoEoXgqWLCY0kUXhmyKwnbAM/Frhtqa0bX1+zXkPqbcJ
 l7jBWoP6eXzWEHVUcU13ELVnuMh1xe232/Lys0fJpR
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id
 5a478bee46e88-38b277ec329mr569920eec.22.1797903467683; 
 Mon, 21 Dec 2026 17:37:47 -0800 (PST)
X-Received: by 2002:a05:7300:2d06:b0:375:ed63:5f12 with SMTP id
 5a478bee46e88-38b277ec329mr569878eec.22.1797903467115; 
 Mon, 21 Dec 2026 17:37:47 -0800 (PST)
Received: from YUANJIEY2.ap.qualcomm.com (i-global254.qualcomm.com.
 [199.106.103.254]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a99fea477sm28865447eec.1.2026.12.21.17.37.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 21 Dec 2026 17:37:46 -0800 (PST)
Date: Tue, 22 Dec 2026 09:37:38 +0800
From: yuanjiey <yuanjie.yang@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: robin.clark@oss.qualcomm.com, lumag@kernel.org, abhinav.kumar@linux.dev,
 jesszhan0024@gmail.com, sean@poorly.run, marijn.suijten@somainline.org,
 airlied@gmail.com, simona@ffwll.ch, konradybcio@kernel.org,
 akhilpo@oss.qualcomm.com, jordan@cosmicpenguin.net,
 antomani103@gmail.com, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 tingwei.zhang@oss.qualcomm.com, stable@vger.kernel.org
Subject: Re: [PATCH v3 8/9] drm/msm/a6xx: clear the GMU TCM retention on
 destroy
Message-ID: <aynUYjbzSmFkGFAQ@YUANJIEY2.ap.qualcomm.com>
References: <20261221-dpu_unbind_rebind_display-v3-0-edc3853202f8@oss.qualcomm.com>
 <20261221-dpu_unbind_rebind_display-v3-8-edc3853202f8@oss.qualcomm.com>
 <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <b5549bd0-c894-4450-9b70-c923865e3ac0@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=SPbXx+vH c=1 sm=1 tr=0 ts=6b29d46c cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=JYp8KDb2vCoCEuGobkYCKw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=M9-P3Kyzolqt4rZxJNsA:9 a=CjuIK1q_8ugA:10
 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX5peBIDf+BanF
 XfIJuPDVb0VD9kfJqZVCgANZCtPpGY2F/Y5pnYiVVk0F4SJiX7dz1/TcI2VdCPw1Qzj2OS9y1yh
 XSKWwPzXofi3M58DiV9myoD56DEJTjQ=
X-Proofpoint-ORIG-GUID: RRe2Bpea3xkBP1VvHng0C2Z20BGBe-7b
X-Proofpoint-GUID: RRe2Bpea3xkBP1VvHng0C2Z20BGBe-7b
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAwNiBTYWx0ZWRfX8/XcVPDxRcsb
 tbcBiKoVn03ycGzBJ2ijoAXvNzvlF7gH1/46Yb3F4v5SMK095AiNLW0fFjx60l5TgC2atiCmBkQ
 lTZsHsw1KZ1smN2Crsz2eGdGnUhARLlZuN/8QWF4AciSBrtLSY3ii22wlEJWjSmLgd4yupJOMOe
 NPPHP+HtcJg3b0N008e9uUM+Mxqzrm8QdsHFa5I6uD6sJfZwBxClzZF2ZrzLzU/qPegvIDW0F1L
 c1sWgqYuBHuzvWQVVoR+6gRR/m3skEct54GkomilTdLJBxWF7805mnOKrJNF97tRa5dDAIuuQ/B
 9zwLiq3c3yTfIs6T+5tWyD5AsP8Y74HpslC+lXBESjRhODIpn9lk07f5wF5GqZDpdJOJPHHspqs
 Xppdk1MWVPuoE4ainqpbr6JYdQr+mGgFYaG2ffjWVhEkH8j1rtTxkvREF1kzspQfHfqqZMJd5V5
 UgD4vaR5nV3tHxK/geQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 impostorscore=0 lowpriorityscore=0
 phishscore=0 malwarescore=0 spamscore=0 clxscore=1015 bulkscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220006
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
X-Spam-Status: No, score=-11.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 21, 2026 at 12:15:06PM +0100, Konrad Dybcio wrote:
> On 12/21/26 10:11 AM, Yuanjie Yang wrote:
> > a6xx_gmu_resume() warm boots the GMU when the TCM retention flag
> > (CX_MISC_TCM_RET_CNTL on a7xx/a8xx, GMU_GENERAL_7 on legacy a6xx) reads
> > back 1. The flag survives a GPU unbind/bind as long as CX stays powered,
> > but a warm boot skips a6xx_gmu_fw_load() while the icache/dcache/dummy
> > buffers of the new instance are empty, so the first GPU open after a
> > rebind fails:
> > 
> >   *ERROR* GMU firmware initialization timed out
> >   *ERROR* Couldn't power up the GPU: -110
> > 
> > Clear the flag when the GMU is destroyed, so that the next instance
> > starts with a cold boot like after power-on. Skip the GMU wrapper and
> > RGMU, which have no GMU firmware and never use the flag.
> > 
> > Fixes: 4b565ca5a2cb ("drm/msm: Add A6XX device support")
> > Fixes: af66706accdf ("drm/msm/a6xx: Add skeleton A7xx support")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
> > ---
> 
> Sashiko is concerned about races on every patch touching GPU..
> Please check if they're real

I have check these sashiko races  report, 
5/9 (SMMU fault vs ucode_unload on a failed load)
6/9 (sel_worker vs pwrup_reglist_bo)
7/9 (adreno_system_suspend() returning -EBUSY)

Look like here are these are pre-existing issue, need to fix them first.

Thanks,
Yuanjie

> Konrad
