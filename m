Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B154606A689
	for <dri-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:00:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=p7YdrlWv;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kxQ3KyqN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9D388112BC9;
	Thu, 10 Dec 2026 15:00:25 +0000 (UTC)
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com
 [205.220.168.131])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9944F112BC7
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:00:14 +0000 (UTC)
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BAAJHWH2667640
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:00:14 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:reply-to:subject:to; s=
 qcppdkim1; bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=; b=p7
 YdrlWv91QrpzXxjVPLORiGwGVoff4aki3Qe8B90au1yecbVCJsAYkWSlGPGq5KuF
 JnFFQJYX43/zeHf05EbhrDK89tMPSFf56TJhHzDAwIaIAucCT//WZUyAV6ahH5GX
 hiImkSWWpn0RmVdiYgJZd8ZZnslWFpy0o6k891F0I8RLplsYmYTpQOVvrSS8fGj9
 2qSyA++AeJotCKaNhVzmAYmlmJEikijjfcuEbppUcnUdgl1w8rl4THHcfDWXzBtw
 R0MzDDd8fNSqParmMqgnYWvoMGUYp/DBvIVKSdmQiuM7VE09J0t4WyoBGQJXgds5
 JYzfSKl1jHaa2OjWZs5A==
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com
 [209.85.210.72])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jft7s1179-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 15:00:13 +0000 (GMT)
Received: by mail-ot1-f72.google.com with SMTP id
 46e09a7af769-861598e3f88so828470a34.3
 for <dri-devel@lists.freedesktop.org>; Thu, 10 Dec 2026 07:00:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796914813; cv=none;
 d=google.com; s=arc-20260327;
 b=Nu6fSqdlCu9PaGQCx/43ykIhOJDkuYKBAJS5ywqfPTT/dNTmyVQox1dRxgwXCQV6sF
 0g0Bnl8uWJdXDNaIl4waxvnBqVOyB6nuLDJ/2qm4CbbZ6b1YBt8Z8FBRC1FYfw3KWKsm
 l55GjLRL3gMuktDwunrf1+UpK7Du7QTu1ogst3ij7vHgD+81OaKDq672dZYQFdTKfLEM
 hR29+0tpScnTadFVee0k1yIKxX2We/KmSbXpPM7Jq9u18Ti1SCSniBwaXPYfG2RFi32O
 Mt2JK/GVEhK6p9vXWt77nCKjvcLfy9eTbTSDo6gs6I7p2jCh/usKYvnVkrjN1m4LnCKd
 E3lQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :reply-to:in-reply-to:references:mime-version:dkim-signature;
 bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
 fh=jX6gsVDCd8EiXVplK7xoFSXn9+U1sAqavEoivdRjQaE=;
 b=aDMseJNtGzQYYaw1tfo/sV2NYR3j5H7htaNuV93ttdSKXopR6+QCKCYZB0G+Hl+5RO
 NGg1kF0ZrV2CShe1hbl0azuv9EDn64XSCjm842zX0/dJaASc+PzCeJHeZPzYaSkaZZh8
 mQjVal2eqkTCzKImfQ1x2XHc+VT/1hP6AZZ3p3xO6NBfreTIGWx7+4QQU85z1u8eTHCP
 R6tNCU1MQVf5RMbPkC6/F+w2dVnYX0WXglpim5Aq4lwyH9Xo4nzfzgm/JzLv/qCY8AFc
 8Jn0qzqY9P0xkNJMbK4RZJUyjgGIEuSJqBinkIQ8g+LGuPr9TNvCjqYBjp54vsQW+T8j
 HTUw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796914813; x=1797519613;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
 b=kxQ3KyqNGGLdMlBxCi83yY1PwDzNGem/suw/aQobpZowzZ/RbhHTVadhGX/0XcaOgx
 OfbNblsBDATxsr/3yAJIGGGK7/UWJfdGWfYmGT4BMRGzQ8Td1t0gFuoDC7YSe9WSpr8d
 Lhf1xxoD9tasd/+rSJdF/dw/DGvfx/dz6vQfoF+CGAei1dJJvm0wLr8zq1DzIpiiz8AF
 JsXTiiCqODQsTfM8TcNFLiMXwUXdQpV0/saJZ40l4GofN4EC/qE0E7WEz3l9zLExblAk
 qlmY2Ionmxzb7/NcUsdKOJgXnEek2Qhs6bt5IgfwA6ShqIT7w0A4pj3EJ/SE4cao0ns2
 hC2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796914813; x=1797519613;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:reply-to:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=k9wnY9P+DJ8NEzrNxFFI2aQiYjDlOzrJEYzL4h/PsVI=;
 b=vAJQxYxHVIC6tNUH5mDo6fgX7qJHd49a895PUHaOreIz6MeYqSEMk9uRMfj7IQmTYN
 g/aX9DyUBKOw0Ey+jpfrNnrQhSt2a21chtgDHeq/cTdk66zjf9DqbDBL3Vdc60PV4Ibo
 lMqZ7Iuer/H+l7PgpfIkneEvJgshnL93NwS2+7kU+Wa5QdHfSSMIDymovXI+bd1xrTQx
 rCFbbguVYLLta8CY9MqDZ8kUhXgQMY+jixmcDLSQDve7Nz9KfaTs3Pq9K277JFykOrPH
 7Gk1tWlPDa/xvd8vIEUDQAZ5K66LJeNp6e9douuwhJHvCVO1Y9GaV8PNRyAJsn7u9Lok
 ftvg==
X-Gm-Message-State: APuU4Z8p9A02yCkHBt8irqSOxh2wCqmvZMJKk27nHhJF6hwCD7q4LWtB
 VX2t9I6fWP784oWdvhlZnobdbzyKaujTbjpbl5j6L15rjGGtYxwfnYRT7zRTtP0SXVFfCOl5BF1
 hrggjx3FXi+TMqzRVINKzu/0wgaq/gmzqnw1s/DIN71T24mnd+WQGEg3t8BnOvJrjNe0c9ZUn6a
 QC9/znBY5aCSRwgyzwPimrYoV3yrnZqstmgAi/KBzBuDb9Mw==
X-Gm-Gg: AZFdTZcDT7YRZ5LkDvi/vQsdXUkb67FE1N8WhwSO+tcmaneSAs+k4hZ9a7Axqm3wXMI
 i6ZszlESSHAolS8FBA37irkeBAYxKYQ4OojVfcERiAzVtTtd0L0xmJ/xVsmqWcG9RDf7cahBmff
 aLidDjButtffluKbA1hiVnkGoGXB1T+u0gTSJFEAlaqUX6BaKF3lDHgCw9V20u9sx95TQvrkcGB
 HWqbaCGTEqQECIxuaqo/g==
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id
 46e09a7af769-8643c3f4d4dmr5182590a34.16.1796914811627; 
 Thu, 10 Dec 2026 07:00:11 -0800 (PST)
X-Received: by 2002:a05:6830:2308:b0:85a:e0c5:dc91 with SMTP id
 46e09a7af769-8643c3f4d4dmr5182533a34.16.1796914810770; Thu, 10 Dec 2026
 07:00:10 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261209222850.1572823-1-robin.clark@oss.qualcomm.com>
 <a859d3dd-ec00-498c-846f-0b4fc885e6b4@amd.com>
 <CACSVV012tWQYXbzUfv=j3Ad+mDi7o7GuDka0p-595q7OMyiDJA@mail.gmail.com>
 <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
In-Reply-To: <87089573-c633-42cd-80ad-bd6251d23cf7@amd.com>
From: Rob Clark <rob.clark@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 06:59:58 -0800
X-Gm-Features: Aa3M54rtjiI0WDrrqOthsgOtYxMHnBJEVK3OMPwZ4TNJy_mQeQyfvono2ys-tZw
Message-ID: <CACSVV00FaqEfeqN=uOu6thJ5uDkqMaYZC3d++r29aaid=vpdjw@mail.gmail.com>
Subject: Re: [PATCH] drm/gem: Add some cleanup
To: =?UTF-8?Q?Christian_K=C3=B6nig?= <christian.koenig@amd.com>
Cc: dri-devel@lists.freedesktop.org, freedreno@lists.freedesktop.org,
 linux-arm-msm@vger.kernel.org, Simona Vetter <simona@ffwll.ch>,
 Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
 Maxime Ripard <mripard@kernel.org>,
 Thomas Zimmermann <tzimmermann@suse.de>, David Airlie <airlied@gmail.com>,
 open list <linux-kernel@vger.kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX28qDvkG0YwD+
 rRLeh3xCmXHbPNZbTeJ7EpbcHk8px+/9V+iXwuML8C49gOxHfWYL27Lj2IFhJKZgI593+UkqZvB
 LrkD7borARXdEST/PZ82D+r5Tb+9f7Sk3Km3FdOTHEY7dNcs0GVtmT7eWICp5Cf/3yGnT3LGtLN
 fmbUxG4JR1qQvFKbD45Bj5i51zVjOv6cgpXs3tjOS8D+j148tpMlAMBIHdqwM9IBht7NJMl+aJ0
 KyUbMaP0KYz2ns8i48TyQdMdTgy5C8oimY2DqoaYLVkeqw3sdC91V5Tbvrep7GEHt0Bt09s9Db3
 Y7EufS/uzK377Dh01SHNX6RnniHx+9T2c7qrXg7HlF50mu148Vi/I4PuMIlXUBzmM6sxG8irQJx
 m8imj3HKpLG69Yu27PCAo9voQ4Dq7wO8Xx/jhWZV3aQWfR4JbyDzlEEvBEgD/RRLReRCZJC1XaP
 rviSb5DZLb6GhixtXnw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA1OSBTYWx0ZWRfX833DyU45Conb
 HbsIJ20eSaB9x2X2qPqrdH61+3RYWhDCrNFCQTlp1cMtAt3hCGdj0ZOhGHLI+gsvlPqvmbnOPRR
 Ehp1vZ5yev1DnTP0WxDQciusHyOXnn8=
X-Proofpoint-ORIG-GUID: jPb3SwIEYbkAKkZMRncm543p0O3uMjhV
X-Authority-Analysis: v=2.4 cv=FuaQbGrq c=1 sm=1 tr=0 ts=6b1abe7d cx=c_pps
 a=+3WqYijBVYhDct2f5Fivkw==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=DJpcGTmdVt4CTyJn9g5Z:22 a=zd2uoN0lAAAA:8 a=EUspDBNiAAAA:8
 a=7C4XNceDggglpQHx_6QA:9 a=QEXdDO2ut3YA:10 a=eYe2g0i6gJ5uXG_o6N4q:22
X-Proofpoint-GUID: jPb3SwIEYbkAKkZMRncm543p0O3uMjhV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0
 priorityscore=1501 malwarescore=0 clxscore=1015 phishscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100059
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
Reply-To: rob.clark@oss.qualcomm.com
Sender: "dri-devel" <dri-devel-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 6:48=E2=80=AFAM Christian K=C3=B6nig
<christian.koenig@amd.com> wrote:
>
> On 12/10/26 15:43, Rob Clark wrote:
> > On Thu, Dec 10, 2026 at 2:50=E2=80=AFAM Christian K=C3=B6nig
> > <christian.koenig@amd.com> wrote:
> >>
> >> On 12/9/26 23:28, Rob Clark wrote:
> >>> This lets you do things like:
> >>>
> >>>       struct drm_gem_object *obj __free(gem_put) =3D
> >>>               drm_gem_object_lookup(file, handle);
> >>>
> >>> or:
> >>>
> >>>       guard(gem_ref)(obj);
> >>>
> >>> And get automagic drm_gem_object_put()s, to simplify error unwinding,
> >>> and such.
> >>>
> >>> Signed-off-by: Rob Clark <robin.clark@oss.qualcomm.com>
> >>> ---
> >>>  include/drm/drm_gem.h | 4 ++++
> >>>  1 file changed, 4 insertions(+)
> >>>
> >>> diff --git a/include/drm/drm_gem.h b/include/drm/drm_gem.h
> >>> index ed329408acbe..93da7144d158 100644
> >>> --- a/include/drm/drm_gem.h
> >>> +++ b/include/drm/drm_gem.h
> >>> @@ -34,6 +34,7 @@
> >>>   * OTHER DEALINGS IN THE SOFTWARE.
> >>>   */
> >>>
> >>> +#include <linux/cleanup.h>
> >>>  #include <linux/kref.h>
> >>>  #include <linux/dma-buf.h>
> >>>  #include <linux/dma-resv.h>
> >>> @@ -586,6 +587,9 @@ drm_gem_object_put(struct drm_gem_object *obj)
> >>>               __drm_gem_object_put(obj);
> >>>  }
> >>>
> >>> +DEFINE_FREE(gem_put, struct drm_gem_object *, if (_T) drm_gem_object=
_put(_T))
> >>
> >> The if (_T) is unnecessary I think, drm_gem_object_put() is NULL save.
> >>
> >> Apart from that a few uses in the DRM subsystem code base together wit=
h the next macros would be nice to have I think.
> >
> > Yeah, I should convert core over to use these.. before I do that, does
> > anyone have strong opinions about namespacing (ie.
> > guard(gem_ref)(..)/__free(gem_put) vs adding drm_ prefixes?  These
> > expand to static-inline fxns so symbols should not leak outside of
> > drm.
>
> I think I would prefer drm_gem_* just for consistency, but not a hard opi=
nion if there is a good argument for a different naming.

Mostly just avoiding drm_really_long_names_lol ;-)

but adding drm_ isn't making it that much longer, so ig I'll go with that

BR,
-R

> Christian.
>
> >
> > BR,
> > -R
> >
> >> Regards,
> >> Christian.
> >>
> >>> +DEFINE_LOCK_GUARD_1(gem_ref, struct drm_gem_object, drm_gem_object_g=
et(_T->lock), drm_gem_object_put(_T->lock))
> >>> +
> >>>  int drm_gem_handle_create(struct drm_file *file_priv,
> >>>                         struct drm_gem_object *obj,
> >>>                         u32 *handlep);
> >>
>
