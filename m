Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA075606A329
	for <dri-devel@archiver.kernel.org>; Mon, 14 Dec 2026 13:07:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=n03gkNM9;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=X6zWU3Pp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58CB310F5CE;
	Mon, 14 Dec 2026 13:07:04 +0000 (UTC)
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com
 [205.220.180.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D675410E57B
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:06:52 +0000 (UTC)
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BECoAdS2988681
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:06:51 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-type:date:from:in-reply-to:message-id:mime-version
 :references:subject:to; s=qcppdkim1; bh=XTAJHy/O2WZ97w2OfqZ8YHH4
 sWvI+us5zvNDKe5p58k=; b=n03gkNM9jJ+RN2MxJQguVed1o5tEKwJws0vXFAo/
 +A+2yBHaWgOMc7ppqLAy7jSD6yG5P7vfdXcnhC+mRqRV/fG51yf1Q4AumWldzW9j
 /WN/AhT++ZAdSMoU9igWivcQ9Rp4fw9mgwcGQcyGJPPLsTWDo1h5scttLQOXCHj1
 xrhekGLL64gaL0Yet5UQe8dHNWQyMOHdy7Tqmiltpu/jcsEMZtRLwXuaLWkW65yA
 uCLEKwXX4EMxsDryk9Y/j02zcF7clJHUT4vMUbkkbEkMqM20B3jpD/1lMpdUZ6dp
 xvCh0a74gBJSDuPL9+lWF6EONyl8HpXUtH6bn1L7LG4+ug==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com
 [209.85.160.199])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjgtfg1qg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 13:06:51 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id
 d75a77b69052e-5363763b556so55180541cf.3
 for <dri-devel@lists.freedesktop.org>; Mon, 14 Dec 2026 05:06:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797253611; x=1797858411;
 darn=lists.freedesktop.org; 
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
 b=X6zWU3Pplh5qXxSKYMWtAkDfd7AWkZJ6/zEl2pejYCELaVzhNtOX0CT/2a6eywLXK5
 fRIRyWzAJbeaPUseejxBeXnoZy+NK3lwywl7kxHqOATfTPzMMyyKIVFgqDwilD5sx5/H
 C36Huxo0RQc09DrG7KFoS8iN35fHdvZ2YFJtckbWYkvLkivphV+AlHZPpC7yK4e/C3eE
 AV/39KTWsTLoIv4k1fgV4CG8t7P2kJ9s5fa1dKbc4+tETZ1v0bgqumwen5cvL5mtXYv4
 /RnNxqX2DuiHClnANo2go3CAoaczVHTdPa8PuNVE26sIw5x44ydr7McOPeuCxY8pr/Mz
 l+kg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797253611; x=1797858411;
 h=in-reply-to:content-disposition:content-type:mime-version
 :references:message-id:subject:cc:to:from:date:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=XTAJHy/O2WZ97w2OfqZ8YHH4sWvI+us5zvNDKe5p58k=;
 b=cTzdg7NEumxJi2BF5LbXmyyF1snzvyx6bDm80Cf5g9zn6WFGRtyo/SAKJeAght4fPJ
 N5YWOxoPSLyNH4g46zPNJhWgnUipDbiGtGGx0WLPdYXUGyi1EKqOlyGKg3m6sr2q8F0m
 zlpXnz8fN/oAe70VzTRm40eW2erZl6xdwL48/u1U3kbezyi3Fw+GWaqbF8rB4ewDIAC+
 Bd9u53pXT/gI4UzfRZNkwCB4wL3Ha2P6QW2FLMOBDZ5kO42PupAtmBYJO3zWgy3RnPvf
 N6BLYttEkfneRUGn7TV1aKcfd7YROKq4V7kisljCA6i5dHX+7bMdJE8+U9QdzW1LpuGW
 oEew==
X-Forwarded-Encrypted: i=1;
 AL+hErEvUuQ0Pm3xMutT5n7jkBXyEEvXXlT44WZLyubi6UcWsCswZS79jhL7WAxdfRrb45fETvKqau54ewo=@lists.freedesktop.org
X-Gm-Message-State: APuU4Z+EVG/X5XRrzoXwtaWap6Qvt0zHD8tkidZD+hQcbRx4Ug2yznCH
 H8aslZCudRrpnAj/4cQv3Lrb/Yj6maxwekjxudy5En0N2fxHXeldpe4gg4IADkYa2Fg9ZkFSkPi
 eKFxlt6sNDGkD1denMVQMzH9LR0/pbu/dRIo7S/52wqZIAEQUSZ0rN9IHtAwlpy1ILQvg36sfqL
 VlA98=
X-Gm-Gg: AZFdTZcA6d7VVPJL8RS67qLRsPcFRvy1LU8lDoP+a5C5rDA8WJo2+Deoi24C1bamgRn
 SzI5DbIRhECMqt4jeoSq4fdOUn7OJxDkv4zlWboJx19N/1c/d8x3lmndjC0Lo2LuTK2dR9NI7T2
 WozlELzRZrxcvNtWifEEWMYZ68oG80vfklqBdtVJjmSFpp9cjDrE6FKr+y7/qfM4LyWY+UWjaRS
 xdSh0OoeQ/K7VdTTIKTZqNvVsKnW2YgN9O9QFigQhzqjajsogzIIMhHjOAMUQVKq4nXQxoBYw0T
 mwWv/UYVdgWMWFnjHEqJX/sjxZxhdclNdM/VTDPZeJXCztWWRIE/w8HB2fVc37+vdktaoev/DGz
 3HpbldaeLODIpWDRaPlNgVIf3pOMMXVdyhMynA8WvKVeCsQgU+/tc8kMkvqCF+tuIvJqZ4bFr
X-Received: by 2002:a05:622a:1a82:b0:536:97a0:cce1 with SMTP id
 d75a77b69052e-55eab5d22d7mr114903011cf.52.1797253610600; 
 Mon, 14 Dec 2026 05:06:50 -0800 (PST)
X-Received: by 2002:a05:6102:6c7:b0:7cc:226a:f977 with SMTP id
 ada2fe7eead31-7db8e1b9cd6mr3280236137.36.1797253284539; 
 Mon, 14 Dec 2026 05:01:24 -0800 (PST)
Received: from oss.qualcomm.com ([82.77.161.26])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc2a4a86fcsm260469425e9.10.2026.12.14.05.01.22
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 14 Dec 2026 05:01:23 -0800 (PST)
Date: Mon, 14 Dec 2026 15:01:21 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>
Cc: dianders@chromium.org, neil.armstrong@linaro.org, jesszhan0024@gmail.com, 
 maarten.lankhorst@linux.intel.com, mripard@kernel.org,
 tzimmermann@suse.de, airlied@gmail.com, simona@ffwll.ch,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org,
 dri-devel@lists.freedesktop.org, linux-arm-msm@vger.kernel.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
 tingwei.zhang@oss.qualcomm.com
Subject: Re: [PATCH 1/2] drm/panel-edp: Add Chrontel CH7513
Message-ID: <vctyaxifdnqnk6tm5jhepvi4nny3a2n6hofkrdm5nhiyajv2v5@dehtvxw5m2hb>
References: <20261214-hamoa_come_edp-v1-0-a1e60279ce19@oss.qualcomm.com>
 <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261214-hamoa_come_edp-v1-1-a1e60279ce19@oss.qualcomm.com>
X-Proofpoint-GUID: rJjk_VnlIR281Wkq49mZytvBhFmQwb9t
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfX3JoybtDdOHi7
 /33aObqZVPtFpYMi8A8I+rSbXGFnAO02BtpgjRf6z7u+likeDZzDhDeAgVHU7yR7RW6VCvyKlzD
 yNNc9PM6UbvTRcAAFTnThjgV2Fc0dQt4BXxk5VCp+AzXsGoXKbHwsXN2jagcQesW38p18VP1ohW
 Wg/MXUGyZ4D0qCnyNtt2W5WC3shfIk50BcTFdUTCP2xu/Si96TkArfE4yEqS+TR/PouRFvQnc9B
 YjshUbgAVhc+dOar2CAUVTpK2Fd3eJyTuja1nqNg4rImJtjEy1OUdiPioL5si8C7uYRLp6Z07yi
 gftfs0DKEJKxGYKkpwmzwWKb+KxgasU1Doybqglcw1liWHsP1Zx+oxS64Ovp21A4n0tTAwJ7aYf
 j8OPqsWmJudeWuqp4jAtUU8hYh62VVyil2Z8wB6+RNCp+oStzjn5AA2GAspgcvUGVFdvzbjfKBj
 MkUWPHhZvFvKfXjnnfA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MiBTYWx0ZWRfXz8bCM7Lgs4xX
 CY1TmHj1v05GZJMbQC94cOgeEjMhVh58lmseCQdQGl/pP79/hBRB1L49d/pr3/mgd5N3+N7Uu5u
 cv9vjQzqEmQN7V+YT+RSw6guk+BVM7Q=
X-Authority-Analysis: v=2.4 cv=e+GT2qp/ c=1 sm=1 tr=0 ts=6b1fe9eb cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=SpMlU7X97J/MInrigadoqw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=FgQED-ao8xzG4Paq8bEA:9 a=CjuIK1q_8ugA:10 a=7jBqKnKQzRwA:10
 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-ORIG-GUID: rJjk_VnlIR281Wkq49mZytvBhFmQwb9t
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 suspectscore=0 priorityscore=1501 phishscore=0 malwarescore=0
 bulkscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140052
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

On 26-12-14 15:17:06, Yuanjie Yang wrote:
> Add the Chrontel CH7513 eDP-to-LVDS bridge, which identifies itself
> with the panel ID CHR 0x408c, to the list of known eDP panels so that it
> gets the generic delays instead of the conservative defaults.
> 
> Signed-off-by: Yuanjie Yang <yuanjie.yang@oss.qualcomm.com>

Append the EDID to the commit message, like the latest commits.
