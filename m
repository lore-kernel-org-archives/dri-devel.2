Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D5A5606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 22:11:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p6oRjKLJ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hZIZPbqK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A90F610E0E1;
	Fri, 11 Dec 2026 22:11:03 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E556110E0E1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:10:52 +0000 (UTC)
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBK7jQC441862
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:10:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=; b=p6oRjKLJNEhvfmVr
 8W/Cdm/H+9Ed1Tj3rj0D2THU/Ra0Qcy9+HiXZRBPVWO/XWkVwiYvPUdd6qnCh/H0
 sGBQ8uOXwxHuCampyAENIOND68/r/ao9iugZvDA7Ic2HssqpFt/jod+RnBmVkQqI
 aID5dvTbT8CPGnTF0XAtekcRg+aRnv9IUiwj6w/qHcXN0ESb2OnrF6RVDN7/YgxM
 a9hQ2GSszB+qwu0JUR136K6Fn36/TqkQxdVA4RwZxL34tchQ5tuON52UXL4Su1sj
 Yt2bA87ldrTIr6F+62NR9zc3XgzQguueedjC3VlZqBaJFRC7blLzTqoaCRFcwqzi
 6GXMow==
Received: from mail-vs1-f69.google.com (mail-vs1-f69.google.com
 [209.85.217.69])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgkd7ssb0-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 22:10:51 +0000 (GMT)
Received: by mail-vs1-f69.google.com with SMTP id
 ada2fe7eead31-7d2dffa1186so439708137.1
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 14:10:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797027051; x=1797631851;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
 b=hZIZPbqKDGGjVzKKhxxSU3EdveFFQPKngUE6oR/djSSqLYBc2kbJyAQH6nGhFSykac
 X/sAiK8+URxOlsfT1BSkxnhbTxK3GG6R5eiiZyhb1jLnWho8phRLCN2nxwPB9PeULRSC
 47CUrZzv5acnh+WLjnTX8bX+3We3lKMIAwREYLT6MXrUl91hUKFJszMto88iNzac+tlU
 D3ezE/zeTydR12uRjxHRzw7JIWTCTZbkl/ZlHp0rYPuZ5eCS0UVTnvLHyYqDjlnRcAqc
 raNSN1A2Y6ahfwcOV7XJ2ayoeWbQPD5zQgg5CGiGrCYxNr7HGXv81NHlzCcLVkRZA9tk
 K5XA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797027051; x=1797631851;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=EcyAPXfnmTl6WE6geryWAKkj/EPJrw3Gi1wHzLkuQgI=;
 b=M50G4yM8QhJ68cYAwdVwcHWGEAosSu9CeRgPeBSARJOhFSjoF8OEzmyTZ/vD48F4vp
 9USpYVSUubZ6OPrWeCgLcwvqOkLLRe7aHMJbl+JF6byIIf/1Nz6Uxr6OfBPgHLuADZIu
 hhQh3j6RxvcEkVmu08iuIHc0TcmN4oEXSQ7cQQFIGfBvQ0eFzFh3EmM/WMtq97su6RRT
 76S/JWiWKPQCQTKwT/AROHvmw9XKop0oEiWjCEAK2bzCUqP4QNsgx9auOrnLjZLZ2RT9
 Rn4lY599aaLBzLPs6I8cGkxlyHLARUvKtgmkGvgWkOarDvOtDBeqy7+1OfVis48FKDNV
 NhXg==
X-Forwarded-Encrypted: i=1;
 AL+hErFl/DqR+Ccb8qR9IVr1LBhZM0TIyO9tx3v6vCJWG0RyxdHm8cZJKcm48oUwlzXS/qi3rJlQbNYKRrg=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGRof4o3kHNOV9x8h2SlyVVi6wZn10zDcZVdmAdzvZeziF6WbSy
 ycQJA7YVOzCWwnwTLDpeVpm5x7/o/IwAVTZiiyJoiG479Vti6Ltqk0uHBYfchRpxtM9fAMnPB6N
 5dtUB6Iy+cqiNskWviynZ7kcsM2blLbFYxgeY4lNCDMnAjEAt6A5jQhElHECLy1XxwxHd1HU=
X-Gm-Gg: AZFdTZeVp623BjKTMXgZ4M5864sihF18GMbza1zrp331Ub7ORuNWsyh3jk1xZfoCGTK
 iXye2gW3STC9tIMLqWGvXfrubU3gWVijgU0OXGy5gh15TbMfsssMOsz5Sh1i+6GxsLCLHgnbs7T
 R5ILCu3Pm1Qz3plTlOPO4S+wQdxCxtncoa87sBynmSDGsizFP466iQ8FNRY2BpPnh/vjGzLz0ST
 FEJi3DObPsaDT9QtlAARqHABg4+M+OVK+ENYruPmayCknw3Sm8wNkhZ8YgFxdwfxl0lekWvvA/F
 2KdLW2ASugZqbEZUr1bzITB30uOnAON+KXjAEr06dajEz06Dhc2FGzlVQhOISC4Nbv8TzXr9ZwJ
 DNyfhmvCs8tAjuYnVgQm1VPWHC4e1QMMHXYOhVv+vAiDukuZkdY3EaL/tDF5MhFlYEIUiC/bvPJ
 QN465j0CQckNOOiFm4PoBpnqzwjSWeRsNAEO3hKF4Sn2yEwKn48eHuTrU3F1g801A7sn8vWzXoj
 JZctck=
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id
 ada2fe7eead31-7db729fe4e1mr3172009137.0.1797027051072; 
 Fri, 11 Dec 2026 14:10:51 -0800 (PST)
X-Received: by 2002:a05:6102:3590:b0:7db:153e:1a13 with SMTP id
 ada2fe7eead31-7db729fe4e1mr3171998137.0.1797027050659; 
 Fri, 11 Dec 2026 14:10:50 -0800 (PST)
Received: from tern (2a01cb0807de0d00b3e43f06996e032e.ipv6.abo.wanadoo.fr.
 [2a01:cb08:7de:d00:b3e4:3f06:996e:32e])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e34225184dsm6744257f8f.31.2026.12.11.14.10.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 11 Dec 2026 14:10:49 -0800 (PST)
Date: Fri, 11 Dec 2026 23:10:46 +0100
From: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
To: Shawn Guo <shengchao.guo@oss.qualcomm.com>
Cc: Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Anandu Krishnan E <anandu.e@oss.qualcomm.com>,
 Andrey Derkach <gabin278@gmail.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] misc: fastrpc: Keep compute-cb devices across channel
 removal
Message-ID: <axx05vTcQqrsomAa@tern>
References: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261201084430.398721-1-shengchao.guo@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfXzTSbOz8G4O4a
 gFI1fTx90nbT4SaAOqIz+9T6wkGcNvVqvrmU+Dn6ud/DAscfjEW+fQx6hvEOb0+C8YIQh0Vo1eH
 5cOZepv4mEx6vx1W1vwdyiw6My1FUT8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA4OCBTYWx0ZWRfXxFEvJJG88Rqf
 D5d+7tmINceRSP379V572ywww5csiY48a2YBkA65kdDVgMyxCt2K21YbWKiYIphEhA68sVKCM+P
 prc4UX/gU9HBNJLA3tB3aejALCdCue6P4h02XsKhsSdxHZWxS2vB1HXZmSx8ibNMLnrVfx+jfEi
 6B8lVI17+pJPwR25kzWC1tcMHYWbScOroHEbKZZjS6UFgCk82jNhSRA+NRQb70tMG80RDFtwRpb
 qLHKaDNmeCtRk+s45vo+BDGEtlPJbWQESlphVl6OzQMBaERZOeYEqK/BxAPgnMkesXe9emlj2ZE
 6TUyuxIMtO/PhDwUDoTLsZ6u2aAW/Ko0aLX9yeizM83vcudl8FVk86ark13dHol1cIBn4UogTa3
 AGp5u3mMV17DzD6y2EXFG1oWC9gYGOkKX3f9z+El+yynxoB69MVYgIdX9DJCauQKy8eTwDwJ0KK
 RAzWdfFaNByvIFCnYeA==
X-Proofpoint-GUID: HjV8qR3gWOdEkVyozT4Hr_TjSyr40PSU
X-Proofpoint-ORIG-GUID: HjV8qR3gWOdEkVyozT4Hr_TjSyr40PSU
X-Authority-Analysis: v=2.4 cv=MJf1C8Zl c=1 sm=1 tr=0 ts=6b1c74eb cx=c_pps
 a=5HAIKLe1ejAbszaTRHs9Ug==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=IMhub2P-MAQHQC_nrvoA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=gYDTvv6II1OnSo0itH1n:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_05,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 adultscore=0 suspectscore=0 bulkscore=0
 malwarescore=0 clxscore=1015 priorityscore=1501 lowpriorityscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110088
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

Hi Shawn,

On Tue, Dec 01, 2026 at 04:44:30PM +0800, Shawn Guo wrote:
> The memory of an exported dma-buf, of an invoke context and of the init,
> map and mmap buffers of a fastrpc_user is allocated against a compute-cb
> device. Userspace may release it only after the channel has been removed,
> e.g. when a fastrpc daemon closes its dma-bufs in response to the remote
> processor crashing, but fastrpc_rpmsg_remove() destroys the compute-cb
> devices right away.

I tested this on the Glymur CRD, with adsprpcd and adsprpcd_audiopd
attached, 10 ADSP crash recoveries (remoteproc debugfs "crash") per
boot. A boot passes if there is no oops or SoC reset and the ADSP is
running at the end.

On v7.4-rc6, ADSP recovery resets the SoC (PSHOLD), after a NoC error
in some runs, and this patch fixes it:

  v7.4-rc6 + 7b982a5e39b1 ("ASoC: codecs: lpass-va-macro: manage
  clocks in runtime PM", for an unrelated audio reset):
                                              3/5 pass, 2 SoC resets
  + 81b3908cf7b9, 112dc91edd51 and this patch: 8/8 pass

For v7.4 and stable, this patch needs those two linux-next commits
("misc: fastrpc: iterate CB nodes manually instead of
of_platform_populate" and "misc: fastrpc: move ADSP duplicate session
creation to the driver"). With them it applies to v7.4-rc6 with only
the context of the fastrpc_rpmsg_remove() hunk adjusted.

On current mainline and on linux-next, which have 5cb8f2410bee ("misc:
fastrpc: drop the DSP-response reference on channel removal"), this
patch fixes the page allocator oops Andrey described, but the ADSP
then fails to restart after a NoC error in most runs. I reported that
in the 5cb8f2410bee thread [1]. Without that put, this patch passes
everywhere:

  mainline 03b7d7c0643b + 7b982a5e39b1, 81b3908cf7b9, 112dc91edd51:
    + this patch:                             1/3 pass, ADSP offline
    + this patch, no put on channel removal:  8/8 pass

  next-20261210:
    as is:                                    0/3, page allocator oops
    + this patch:                             4/8 pass, ADSP offline
    + this patch, no put on channel removal:  6/6 pass

The patch doesn't apply to linux-next as posted: there,
fastrpc_rpmsg_probe() creates the CB devices before registering the
misc devices (create failure goes to err_free_data), and the
err_depopulate path still calls of_platform_depopulate(rdev). I ported
it by dropping the err_invalidate_sessions label and calling
fastrpc_cb_sessions_invalidate() instead of of_platform_depopulate()
there, and in fastrpc_rpmsg_remove(). I can send that diff if it
helps for v2.

Adding "misc: fastrpc: fix use-after-free of fastrpc_user in dma-buf
ops" on top didn't change the outcome on linux-next (7/8 boots with
the ADSP offline), so I don't have a result for that one either way.

For v2:

Tested-by: Loïc Minier <loic.minier@oss.qualcomm.com> # Glymur CRD, v7.4-rc6, mainline and next-20261210

[1] https://lore.kernel.org/all/20261127104354.8452-5-srini@kernel.org/

Thanks,
- Loïc
