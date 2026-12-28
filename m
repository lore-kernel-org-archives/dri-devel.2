Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39631606A31F
	for <dri-devel@archiver.kernel.org>; Mon, 28 Dec 2026 17:50:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ICLieZQ7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3D5410E386;
	Mon, 28 Dec 2026 17:50:42 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 721FA10F0FE
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:50:31 +0000 (UTC)
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BSFkX2C344647
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:50:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=; b=DH8umOpChcArBSj5
 koT+vxRiabpi9ymgt8dNsWq7XZn5ESamtQDl2+YRVLyx4eznsm4tnEYI4lvwZ/N1
 a8fQKoW+HfqN3a3WXUe2d4aztB2FZ0wQG7VDTl2+bk0bxtsxSZLibksSBqv+wS7k
 cwHfVccpxiqjOuRLnIe93i8c2TTkIKpyP2J7+rxodZ+ZGQI0B7Ji0Z0hlhs7DzzH
 mmvFsiMJpHFNxr+muEFlzaWf7ptxvwWikHBAZlqYA2xaJM8xQWL2/mYEGXC6Yn6D
 5MvNtbnkuULLdA2NG/AzTFpf6jNf/OeBZ9eJey/GoEsUoPT7l53MRsyBReayk6fi
 hZSOuQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com
 [209.85.222.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4junves85h-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 17:50:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id
 af79cd13be357-95275a70b81so1037062485a.0
 for <dri-devel@lists.freedesktop.org>; Mon, 28 Dec 2026 09:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1798480230; x=1799085030;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
 b=ICLieZQ7YDratdZPQQ+hwdLVf+sUJhgt6kyCcrIw15kU1wy0cbABM6slPvflon5T39
 BeQcJ8Q+HJd9cBDlP7E/7WlGYDFFu0WE+A2ea1X/6YqUPXClsRtwLpvDFxqvcmTQH/BH
 C24vkZI6wSWlCU57lQfq1JLRubeTopOshfIqNCq0sB4qKEZ4lXSp0JLljGutJZ8kuLx1
 HJmzAVTb5hyi0Tv6BMXL4ASnaPQHXG8YTsBXi8VaMZpVLPzyxVfM/ZljDGnX4zpl14+z
 u3wOn8WDp1v0eHRC7590X2o2cvn0C/Ph0PUngYi3Mz9yQpwjCKhPJreJr8s7oaoa6Son
 uGGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798480230; x=1799085030;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :content-type:mime-version:references:message-id:subject:cc:to:from
 :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
 b=BwJNXbe9QzEf+xr9oeMe29jzaO+4pzDh/FBix9DavfM/UUlzyxHhpYjnskc9mbQx5M
 MHHw/yPW1+05sRgEDDz9INIWl3Sau/b3pr9tFT3zvNwKE20Di8nZLafMtHT3GsXuocPx
 CFLjLRpTRhRZGHpGl5ghs3fAG4HYUq8reu1OrtItJEyerK/oKZA0pjjwFK5cSlqNtSgX
 oNo/K2LTchczHcCHsVQ/5ZAOS5RVlUFa5XQHl2HsnMXzyDELf0RB5Kru2RNUepVlxqOL
 ZZWQi2LJfuoap2ivv2FKtWYQbS1HADG0cpC8hrxLMxCWqsIiVXrvyCShKGn4a1jtqDid
 DpIg==
X-Forwarded-Encrypted: i=1;
 AL+hErFB+Kxq2r9P6mmTZ3ivLppI+YnlGkjt4kJI5bCv3qmwYujkEe4JvvqPuW5VJEIFzfA5Vo/79I/pcnU=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uH2DkbHinklQ5V+YwSKuTTqueAIOY0Ly12C/3vatZ9jYzsv9/XW
 dsauuxxiidbQeFPAgijNZcGeqLvVXCjWyHEz0Bo+cxoCiE4mXjxVOFknQLe9U+NhA9sO+aC6Ob8
 QJm6IIyO2zL0t3caM14QLcqX1sQDD4GYbgjj+/j9A+R/643pkCQU3YvMIZ5L2EA+TND5j0zQ=
X-Gm-Gg: AZFdTZdb4XKb3v/v7wtqt4ICKzuuawxi6fmoNiTQiFD5pXGRy7D/e1yE85rVKnluXSp
 Iw4QF5ggYPN9r+5Oz4Fb1DpZcrm9yMd81sU0orJXugn+/xvpmfbdRAYcastgY4M0VRJ5kpkwPLK
 66LiEiDodVFFJtjDemR730nvbn1vkwISsKRaOzF5zOF4YxWgPWFBP9qMNfTtRrpJ0lnbfGXxwT7
 oaZsgth8trjBT5MMIM4nRVd+1c5jJjvr7y7kFqe+7qfi5M45X2rtRffAopt760BdCA2CsHA3l1+
 Kzf4dNZ0EAWL2qp5L+gc7rE6SG4wtO7ubpogIkyGZOc2lD7beDWEkZpDTbnxSvefVohGLp4AxNh
 /jQwNXFJP2LwbX9PnN08WY7wNBxcwFYPmIRqo4voTYQ4Gmff/KTotAUbEjw2Mu0BQ4rHBfbDG22
 Egg3FSFHOfMOaehPS4IJryXpQ2PbbjZMnJ7t5nqHUMM/fWVKFYq5mBG8QgaEBzrQTUDJP75Bec
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id
 af79cd13be357-955a2924816mr3822359085a.34.1798480229771; 
 Mon, 28 Dec 2026 09:50:29 -0800 (PST)
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id
 af79cd13be357-955a2924816mr3822353885a.34.1798480229263; 
 Mon, 28 Dec 2026 09:50:29 -0800 (PST)
Received: from umbar.lan
 (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi.
 [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c5f8815ae7sm1125532e87.15.2026.12.28.09.50.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 28 Dec 2026 09:50:28 -0800 (PST)
Date: Mon, 28 Dec 2026 19:50:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
 Srinivas Kandagatla <srini@kernel.org>,
 Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
 Jianping Li <jianping.li@oss.qualcomm.com>, Rob Herring <robh@kernel.org>,
 Krzysztof Kozlowski <krzk+dt@kernel.org>,
 Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
 Bharath Kumar <bkumar@qti.qualcomm.com>,
 Chenna Kesava Raju <chennak@qti.qualcomm.com>,
 Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <neuqvai7mfapb2pjaq2wlimcoeeautvx54xbjqhcl72fo32krr@rkyfdnxu5dbg>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
 <azKT7rGR28l-BUPo@tern>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azKT7rGR28l-BUPo@tern>
X-Authority-Analysis: v=2.4 cv=P42vFSAu c=1 sm=1 tr=0 ts=6b32a166 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22 a=4DS3thZWZz4h6HPJQIMA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: L7Uke3AqTWtu9mkLFCOYOiuEc8t_S5r_
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfXzSvHextUfqfA
 +FnK6n9AOfC18mBkoKK1NLq283xr2VV9sBcuug1PdaTn4asQosRGwrqDvtQ2eCtTu8veiF4IA3E
 bjYwFTmR6OTjthbfS+8dQN8BD61B8/8EafUiZpeeC4HYD4EeAJS6YpyDlxW5VTheuXR4WtafpeF
 UhC2w7F9JY0yWgyK70k+d7Nh5XynfN2Kj17ls7ONItNrib+dFIY/QbPCY33OD1KJHnENdUV2z36
 5+m78jyhNwNoBFTm17VQ+z9GCV6kAQssQkMjcgBvYwYPlIGVcycY7O0WqImmju4OaYszXB0r+LV
 fG/vyE/PYVyok92UsAL52uj3yDbtAclFfJSgwrja0beH2qC5jIEjVws/OfNywLIQIxdDLbv/ZjQ
 xk+9/amTrnlmtJMRNTItsckgmjyQzt/QF6/A4CAXB9lKOn2ZtZw1xBvhiAcSRe2D2Vm0PrEJXm1
 QIhyJOGdNtNDncHLuKw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX3TQX7vr3+uUc
 MRSRi1quKoD2cG6yTYx1yo1rQeA7WBCTsVO5cu0Vg2ltz9aDJB/qV/bGO9p/8+gCMrpkUh8IMaR
 //t7NgYdpl89CiXWFqeFqRArXUrHT34=
X-Proofpoint-ORIG-GUID: L7Uke3AqTWtu9mkLFCOYOiuEc8t_S5r_
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 phishscore=0 bulkscore=0 spamscore=0 priorityscore=1501
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612280069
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 28, 2026 at 05:53:02PM +0100, Loïc Minier wrote:
> Hi Vinayak,
> 
> On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
> [...]
> > --- a/drivers/misc/fastrpc.c
> > +++ b/drivers/misc/fastrpc.c
> [...]
> > @@ -252,6 +257,7 @@ struct fastrpc_map {
> >  	u64 len;
> >  	u64 raddr;
> >  	u32 attr;
> > +	u32 flags;
> [...]
> 
> While rebasing this series on v7.4, I hit a conflict between this patch
> and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
> fastrpc_create_maps()"), which was merged after you posted v2.
> 
> Both add a "flags" field to struct fastrpc_map, but with different
> meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
> while this patch stores the flags from userspace in it and compares
> them when looking up an existing map. The two uses need to be kept
> apart, otherwise the comparison defeats the fix in f116b7202308, and
> userspace could set the internal flag.
> 
> For my rebase, I made the lookup only compare whether the maps are
> regular or extended, and only stored the two new extended flags from
> userspace. This is only build-tested, but I can share the patch if it
> helps for v3.

I think the current issue is the DT description. This series invents the
addresses just to fulfill what kernel / schema assumes to be required.

-- 
With best wishes
Dmitry
