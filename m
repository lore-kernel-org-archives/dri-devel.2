Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7256606A329
	for <dri-devel@archiver.kernel.org>; Mon, 30 Nov 2026 09:18:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Pj9diSkt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Ep7dDL6u
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3BCC210E00F;
	Mon, 30 Nov 2026 09:18:04 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ECF7110E00F
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:17:52 +0000 (UTC)
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AU5GMIN2449012
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:17:52 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=; b=Pj9diSktLKFn7fZB
 CascL2vgKRXEHYDFxIKt5AfF89Ho247XV35QOgP/uYz4B4tlMrMsRAOimeVrXMXw
 xHNpqPynNtkFIONN34lNq5AXyz0y3CAJ0+WMKPgXUOQjMmjeJtVB+v+e3oT22BW1
 0py0prm7lurMUp4+ViLW94PuQ+AeesG6yMGv3oNw2phpbP96Gn2CaC0kJuL27cdz
 g7X0Hiz8p3+cxQWgqlc5aw5BGwgdlJbN/Ukgw6UlRXSAINGLeE0VqPcbWVERJsCT
 yeSGYdFOHJUDTStkQeXBAM7pAhwtJPgJP3YL4kEFl8MxcFOEN+yjV7eKWyDNadal
 X4GJ4Q==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com
 [209.85.214.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j92qpgwmb-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 09:17:51 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id
 d9443c01a7336-2f0717e54b0so77052245ad.0
 for <dri-devel@lists.freedesktop.org>; Mon, 30 Nov 2026 01:17:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796030271; x=1796635071;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
 b=Ep7dDL6uMNpqZ9luM/03AJT6zYt+U2DtBbmlPAMb1TOsnH7J6nHUa4flfRIUcYKDfO
 HwO1K9FWOko564wvdlOYZAfjgyOOYHb8fRzdCVD9VJU2+gfWukWvXq8hAnEoONS31aaN
 iG02r4CaT9LUJfJfvToiZsqjFmmKbaIY/qgxSO0zYqaQd6ABuFNw88DA7E8L8bHcirM6
 7a3yUubuuQ0doW4cNeXmcVfqEMhMIuGMmhFDfaula+FOuAggPLo5NpIqQNa6C64/UTbl
 EQSZ2iahBkdM1VM39ke9dH+NakE1/Ui4uiMJZcC7zyEiZPMMlH0nqrLsfxUd1mZqGeQL
 17aw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796030271; x=1796635071;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wHfPa7lJwBFGj9/m5h+OUuv1zXXhk6zD8jt9WgCWj8Y=;
 b=V0gyz9OzYEcfx7xS5Togg/DfJRjybF3tFSWLmnflLNqPxGTJPospfPXxkExObqEY4i
 B1UetPo1+I9ukq1Kl0RSfwbjrLbYbylBCIZdxssdUYLJ2n8z8TCf8u4/Wzjr22XsCmO9
 aFyIgRVi+loHSn6czYROvLvQHEJGNipPhVSK91wCy7TSq6MI5MA9ncRn0tb4cvn+niiu
 dGm8QnD7qaKZoAWg6BwHBejj62qqYtzSsBy1/tgKkHetAwcstZlsUrt6Xh5n77UunmBE
 rPOeQBCNnXUHtySuqS+HNEbidiEfwEvqBcPAbyOHgnLNtkfxJpRw2pMPXO+zEI0EyqqG
 UlPg==
X-Forwarded-Encrypted: i=1;
 AL+hErGWxDB1Dwp7rB9NPEedpNOiVtVNiKBEqD2LpidxL97PDhE34BLTzMrlnVS7LboYammEJepd3+o46o0=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z8isO+xkqNShOTf/3DwSn7HWqL0JrgcMvemyrrXrlmLRiybIt4y
 rGt4CEttbgP+EMVSTBjDw6SHAsOCieOYVTTcLxc2GolColp7qUQ1LOyEYQU/pA+MmSOzDOTHGWG
 OCesN0b2wQyCzCb82KGvzP/2SWHpkXnz6l4TSWzfs/ieYLK/iisSYJHWr93P0suiKxrCanWY=
X-Gm-Gg: AZFdTZfwbNZ7tV33Np3cPKdb88Dx+83adT9eeQzR+003EPFtayQkXdeFwEVXh4dtGyy
 DZrvoXuuqCVNjOzFVHL8V2dfwlmiRYl17Lu67LhldvjKhIP4NUqvCHp5MxpIVFN3tg4YKBAXdrI
 oUohNVa0vXmyJ2aZCoshwhlI3KzactQGfI+q+7KHFKtxqba4EuOEOHADgZ1Ifk8yQj7dWJuTNjh
 ZG7gRcgVBufkZkcseS7wYpkUFdFjlSIkS0KiWYrce9W7IgFipUh8DF1/m1DPYuLFUdacr3fWUmO
 lWK13mjC9FEJsSEeFeemA91E3g+RskWWGnukkfV9PmTIxaOMxiSkIbBJ9ghQjjQJSIBfMRxYH+J
 zqDHy7T9PREKscIbI6daOhN43pQ4a22aS5UYgBuhMaqXTEtyjq5aiF1WfJssbyLuIYtKFvkI58R
 Gr
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id
 98e67ed59e1d1-3b41c7b573amr32266891a91.6.1796030270559; 
 Mon, 30 Nov 2026 01:17:50 -0800 (PST)
X-Received: by 2002:a17:90b:4a48:b0:3b4:1884:984c with SMTP id
 98e67ed59e1d1-3b41c7b573amr32266866a91.6.1796030270097; 
 Mon, 30 Nov 2026 01:17:50 -0800 (PST)
Received: from [10.219.56.59] ([202.46.23.19])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b44b82e624sm23391073a91.4.2026.11.30.01.17.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 01:17:49 -0800 (PST)
Message-ID: <50b71f96-a8a8-4d49-935f-2ca66205878a@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 14:47:38 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 00/25] accel/qda: Qualcomm DSP Accelerator driver
To: Tomeu Vizoso <tomeu@tomeuvizoso.net>
Cc: Oded Gabbay <ogabbay@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>,
 Srinivas Kandagatla <srini@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>,
 Sumit Semwal <sumit.semwal@linaro.org>,
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, dmitry.baryshkov@oss.qualcomm.com,
 andersson@kernel.org, krzk@kernel.org, rob.clark@oss.qualcomm.com,
 jgg@ziepe.ca, lingtong@qti.qualcomm.com, cacar@qti.qualcomm.com,
 sandheep@qti.qualcomm.com, Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 dri-devel@lists.freedesktop.org, linux-doc@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
 linux-media@vger.kernel.org, linaro-mm-sig@lists.linaro.org,
 Bharath Kumar <quic_bkumar@quicinc.com>,
 Chenna Kesava Raju <quic_chennak@quicinc.com>,
 Ekansh Gupta <ekangupt@qti.qualcomm.com>
References: <20261102-v4-v4-0-88f2f24a5f0b@qti.qualcomm.com>
 <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Language: en-US
From: Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>
In-Reply-To: <20261106091121.3958523-1-tomeu@tomeuvizoso.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: lU7LdcwmbDiY_1ax3zsZW_NZH1-Zrtem
X-Authority-Analysis: v=2.4 cv=YMQKWhGx c=1 sm=1 tr=0 ts=6b0d3f3f cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=j4ogTh8yFefVWWEFDRgCtg==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=NEAV23lmAAAA:8 a=EUspDBNiAAAA:8 a=CBu-naLjRPz7VT7zxqUA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfXzKG5Q3ORqRbr
 DN0YRyVtU10FpaVhr1wKobmftYoWWKKB26AEQMB6Myr8ug62D1bzMtd2pz0abc4ThL4M65YBrwZ
 mXgarVxcmm0Rz7yWOaTHWj5gxK1gPsc=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNiBTYWx0ZWRfX9sxjrKzdhUoq
 5Hs5hsVqnuHEj1x7sAC+f88dKvuvpKe2H95JS/q0+kLn7+TZG1vU5xmj1+KE1XAMaQvGAkFbRnb
 7etHVJc7bdLkGlS5q7zHbBIZpJaZgL+Wdk7wp9ZP5mklAPDwbNepPcs9FD6egjRTCc4Aoc5fVaT
 hZVCyf5OdsiuhTtuXK915+IrHoSoarzhNIwB0auceJrET41kH2nquIx4xNlAPv9m6chSWdHusDF
 WgysNaUSFvfqDy4rdBGIHr/Nr3xfTtnnJkT1Jp/ssQtOPguOxuEgDQcHIxhQhrioqL036rWwMZF
 kqzUTQG/gOR9p2mnL8gXzzcTIiX2GYUyMFWJuKwb26WJ5FcaoRCUid1xgkY7gfnzqIFUrifX3Ov
 krTFOHQBYVJQmO6MEsDMBADUDqs9V2R1sak/h+e3wgNbaLFYNzdVho2BFqsyl3sx5a4XIOdiyEM
 t7JFLcsYGQCHoEI62tg==
X-Proofpoint-GUID: lU7LdcwmbDiY_1ax3zsZW_NZH1-Zrtem
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 priorityscore=1501 clxscore=1015 impostorscore=0
 bulkscore=0 lowpriorityscore=0 malwarescore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300036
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 06-11-2026 14:41, Tomeu Vizoso wrote:
> On Mon, Nov 02, 2026 at 03:51 AM, Ekansh Gupta <ekansh.gupta@oss.qualcomm.com> wrote:
>> User space
>> ==========
>>
>> - FastRPC library: https://github.com/qualcomm/fastrpc
>>   (accel support: https://github.com/qualcomm/fastrpc/tree/accel/staging)
>> - QAIC compiler:   https://github.com/qualcomm/QAIC
> 
> Hi Ekansh,
> 
> I'm still confused on how userspace gets to execute its compute kernels
> with this uAPI. Let's say I have a compiler and have compiled a function
> that reads some values from a buffer and writes to another buffer. Could
> you explain to me how should I use the uAPI so this kernel executes and
> I get the expected results in the buffers?
> 
> Regards,
> 
> Tomeu

The driver doesn't take machine code directly. It carries FastRPC calls
to a Hexagon process on the DSP.

1. Open the accel node (find the right one with the DSP-name query).
2. Create a DSP process with
3. THe signed or unsigned Hexagon shared object/ELF is loaded(a "skel"
containing your function).
4. Allocate input/output buffers with GEM_CREATE (mmap them via
GEM_MMAP_OFFSET) or import DMA-BUFs with PRIME.
5. Run the function with REMOTE_INVOKE: the remote handle of the loaded
module, sc encoding the method and argument counts, and one (GEM handle,
offset, length) entry per buffer argument. The DSP reads and writes the
buffers in place, and the call returns when the DSP replies.

So your compiled function runs on the DSP via the module-loading flow
and the QAIC-generated stubs.

Srini is working on opening up a minimal example that can be built with
complete open-source tools.
