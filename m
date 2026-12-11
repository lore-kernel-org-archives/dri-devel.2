Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F60C606A31A
	for <dri-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:51:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Gy9ohqxU;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=HZz4OlUL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0808910EA35;
	Fri, 11 Dec 2026 19:50:55 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8316C10EEED
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:50:43 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBH4Q2T2013803
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:50:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=; b=Gy9ohqxU3Ly1WeAr
 LYFX0Hdhj+0GQndTWB+jwJiWWJaNLG+WKzg7JuSeigVswsOD0BPHevMbBEp9Lkqc
 4j7N3Odo66kL0eGcXCooyP0vSc5CRnvx/1Bcl6l51rO4Xi4SM3G4lUVPIQMTGEZO
 +6ztWee2971hgv2whtZlYJdgyopzoE63MQBwHD6Z1atNWcuzF+cxzjHUpVRKv2vr
 0T7l/zdu8bZjz9rLsfHa0LYHG9f+MbljO1+bdOabEFS6jcCwuKd1sLfGarHDlTgH
 PzOOoEpi8uilnZ/9DB1qI7b1Z4t+tluLxc/XSnVsoCyQe3z1CZatQjwD3a4NUZ/5
 NeL+Iw==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com
 [209.85.216.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgn8nrmv1-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 19:50:42 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id
 98e67ed59e1d1-3b49dd1e77cso1130027a91.0
 for <dri-devel@lists.freedesktop.org>; Fri, 11 Dec 2026 11:50:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797018641; x=1797623441;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
 b=HZz4OlULZFzbsNqUV6uerhLblXu3fuNhwih6JjZCbX5p8JhaM5YVYQu+BUIjSGHWww
 Bc+/fzz0dt/yoaHFIjQNwVCA1PWIclfSHbAMe61arV5XV2BmxwTjQU+Ny13UXEQ3jBUW
 1jev1GnQpnV7yiK+Zg7MOi5xIEo3nxatZRv02DM1+utLD6esY8tMhox5sM86go346Pip
 2OcWvCARzfEdlG+UcWv2tGbgCRZqzcnsxtcuos8zx0BxD8ZGQSVMAn5axlqYL/mKwHqm
 7E4BJoxrmi+gfB7qN4ixTkjk+SRd0N/pjAFfaRFtqrjsSsxeI/pIAj2rGIXQeAkAbmoX
 CkZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797018641; x=1797623441;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=fehlGCqKok3vSqtWAxocZZZxrGTZ3vJZS1eTuSF/+hc=;
 b=IY0Ef8FW0fNueuV3n663ojaqvioC/xTi+lTXdLE1gmcN7bltKTPj5QT4Sngqos8BCI
 HYTS3Yypr6bTvvf/d+1WsfzmWM1f+KU/RxSPviUZMqyESrxCzhN7lWnurMUGxKdgPnHP
 dOYTS9jfm6OWCBw38L/eMIng17RL8tQDKTvjbkoFCeCa6d1krE+L0rUfdhhvZ4TzdlJt
 wDXNm2g8kNrUdV5vZpo0ULGAtIygKTSK/Pg1LsXLm3qlu6VUpnBb4EwJOAAXfnf85vMb
 u4gmvw0VvjzQiWcmQa9hg2h93PFJU7RlE/j/WBLALED3KwDav5uwYi+fBIhBPgAv2+i6
 Jasg==
X-Forwarded-Encrypted: i=1;
 AL+hErHRNkf/siysTYSXruw6Bg4W5b1drJbweZdU6oyN8CVtnBeGunYK3IlYvuQLGYetf4kNMVh+9fEg2ko=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uEwf2Aw18ExNKJ93MEG7dPBNH+fA2k4wHLPBy/9Fks7pEU7NBqq
 XKO0CVk682cGUwi0YfqA+d5/OO/5+JV7Q33Fkhtv4EfHY3Xxnawa/oMIgo3CYk/USPauZa+Vq7W
 btYpJBJQf7TCh0QQLQnfg64f1F6OgrnieGqvBHZ0YZMCiDjAi8+30YiZEYJgC7mQw9gREMEg=
X-Gm-Gg: AZFdTZeQYmBZxVnJiguiVNVtrYmO1WHkXK+qsJYtlndke5S6UCcjSf97yYjskUvPd9l
 IklrOwmm+7ylc/LPKkkieSaoaORUBozsVWMadkMJ5v2x7DkOSr7ge3mLQhAiLblec/2XpJbg4l4
 xfEOpCK/zoIGUSgEyMa5lbLqlrYdjS+qrSe7W7QwEO+6XXHxZxlV+11sRvNqsEhGibVdLIzvY4x
 KQBVoPRIwezewZPIfJr19Xl1kl52d6x1QWByZ6oWiv7BE0rE+BdyO6IXEuuAf/g0FirAglOtFwb
 ZKcqqPozcOPWHbk1Y3uKXCxVTiQM7prZs3r08U4ceP0XBHIl0nM7FuZ5SJL21z1ph+HhFlfmsWj
 eBb1RQo94sKvVaKAak5Dl/JZE4XOAsus5hQs8nOf4GyT5Y3pX0EyaoA/8gWZ8zzPJYZoKe0KxQL
 FFsu8Bkj2mC+xDZIiBw2/H4Hw=
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b8ba861fa0mr2959817a91.58.1797018641413; 
 Fri, 11 Dec 2026 11:50:41 -0800 (PST)
X-Received: by 2002:a17:90b:1cc3:b0:3b3:a1fc:136e with SMTP id
 98e67ed59e1d1-3b8ba861fa0mr2959800a91.58.1797018640930; 
 Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Received: from [10.226.59.182] (Global_NAT1.qualcomm.com. [129.46.96.20])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b8bededf1fsm5192733a91.1.2026.12.11.11.50.39
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 11:50:40 -0800 (PST)
Message-ID: <b613eb67-a022-42e7-9688-5cd191ca6f64@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 12:50:38 -0700
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] accel/qaic: hold dma_resv lock when mapping imported
 buffers
To: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>,
 Carl Vanderlip <carl.vanderlip@oss.qualcomm.com>
Cc: Oded Gabbay <ogabbay@kernel.org>, Sumit Semwal <sumit.semwal@linaro.org>, 
 =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>,
 Philipp Stanner <phasta@kernel.org>, linux-arm-msm@vger.kernel.org,
 dri-devel@lists.freedesktop.org, linux-media@vger.kernel.org,
 linaro-mm-sig@lists.linaro.org, linux-kernel@vger.kernel.org
References: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Language: en-US
From: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
In-Reply-To: <179620523445.1748.9890336734113660703@mail.zgclab.edu.cn>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3OCBTYWx0ZWRfX0W+LpJLjz82k
 yGx74Cm2BGuTvgSGRkKfcTDcAz1Eigww+PkbxENoFTvtjnWDkrJNMgDyS8oMYKfQd8ssLoZTjBY
 QvxdUgut6kZOEqvDAvtzqMy0YLUXw50=
X-Authority-Analysis: v=2.4 cv=L5+I0OT8 c=1 sm=1 tr=0 ts=6b1c5412 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=UuN_9RbnIQ-5dlSAKtMA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: RKsdyAC7UTgxn1RgllvN-tFVJDmymvOb
X-Proofpoint-ORIG-GUID: RKsdyAC7UTgxn1RgllvN-tFVJDmymvOb
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3OCBTYWx0ZWRfX+Hxefss95HfA
 MwcsdfzBXyPEnm0uvKRGeU0iyEttKdnur6VUoyFWEEamvzytQvZtclSF344VOpEqz2DgIX7w+Es
 73pND9FchFsq6yl6sQUdds+mZ3FkYbCxsW5t20WbOtGWwtR4qTG8iWDbkYCfHDMCCexAoSO1yDh
 XvxEoLgWpVo+sdgKj/szS2/E1mjqi/sQerpZ0DraCdTlUP/Of6uzLy1J/UGhBoLqDGeGEH6PTXi
 eUYVsaOGqwnGIzgG7AQC1dBfKr8FVOc67OM3EBmc8AuoGA8q6a0nViQHcdVXGNyyzYz6C7c02S7
 e2vt4ffL2iH6jjubw48sJCPOcPK0QdHkcjqNhuI/WdMWXjfgoHsq7+3ce414mkrEPbVUf8acxmo
 VB3HEsL9uC2pf8f3bDeqNiGxzCi+0lvnrUZDr5PZgYt2rfCT22mpChSx25cW5VULBUB6EgxeahA
 1ip0jphwHSsvVRjd32A==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 clxscore=1015 suspectscore=0 lowpriorityscore=0 adultscore=0
 impostorscore=0 malwarescore=0 phishscore=0 priorityscore=1501 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110078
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/2/2026 2:53 AM, Haoran Wang wrote:
> qaic_prepare_import_bo() maps an imported dma-buf with
> dma_buf_map_attachment() and qaic_unprepare_import_bo() unmaps it with
> dma_buf_unmap_attachment().  Those are the locked variants: the dma-buf
> locking convention requires importers to hold the buffer's reservation
> lock when calling them, and both assert it via dma_resv_assert_held(),
> i.e. lockdep_assert_held() on attach->dmabuf->resv.
> 
> qaic calls both without holding the reservation lock, so on a
> lockdep-enabled kernel every slice attach/detach against an imported
> buffer trips the lockdep assertion (a WARNING with a backtrace).
> 
> Use the dedicated dma_buf_map_attachment_unlocked() and
> dma_buf_unmap_attachment_unlocked() helpers, which take the reservation
> lock around the map and unmap calls.
> 
> Fixes: ff13be830333 ("accel/qaic: Add datapath")
> Signed-off-by: Haoran Wang <wanghr2026@mail.zgclab.edu.cn>
Looks fantastic.  Thanks for the update.

Reviewed-by: Jeff Hugo <jeff.hugo@oss.qualcomm.com>
