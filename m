Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28140606A31A
	for <dri-devel@archiver.kernel.org>; Sun, 20 Dec 2026 13:02:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=deller@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=Z9F9OsW1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1CB10E0CE;
	Sun, 20 Dec 2026 13:01:57 +0000 (UTC)
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F4AE10E0CE
 for <dri-devel@lists.freedesktop.org>; Sun, 20 Dec 2026 13:01:51 +0000 (UTC)
DKIM2-Signature: i=1; m=1; t=1797771709; mf=PGRlbGxlckBnbXguZGU+;
 rt=PGRyaS1kZXZlbEBsaXN0cy5mcmVlZGVza3RvcC5vcmc+; d=gmx.de;
 s=s31663417:rsa-sha256:FFb7mSp78//sbieoreHFGU7+/UVe
 m4CxjVYIkm/YGqSu1zyvQqofAERdd4KfgFFMk72i4GuYwkq/zUgsh5ueuib+QPb0pX15p6xBUzO
 VnbEzfnb9FpnEI0dBnrHhaR/8spYwdWkzhKnBH7GtY1coOGjyyBADStO8YXK+KCYGzSQnTtoZjh
 /J3JHwIYj7y45qL3FgBfjoMe4LzN+ArOGeZQBbqmdvJZp//3rGd3XAeGLP3mb6D7pzqZtopYGUU
 3391LXuABzlFAGKqUU7eLmVVdni/n/tF2trEeE5sDqa3YVGhDZ5MfxbOhAi9LuhMeKNOHlPzZDB
 v8FkCOns2o5Zyg==;
Message-Instance: m=1; h=sha256: qOWgEXKoBGt+4LKHUqIGi0JYw6OuBgTETFLbGU/Wx/Y=:
 HXG4QJ3Q/TO8zKWf4SoO+1yhzgJ5AU6pPfV2p3FXguo=, sha512:
 0RCsbRxFjETDlnJxYtYjwyyUBG3Sax1cchaApLIeCmuT14GT44489RNMjQH6WUK4N66uqGdO1JcSafGboK6PlQ==:
 W31D6Wp6XrvVeyjPjSA6NhxMgqSXnrgYzqo0BC+OL4fmc2vy7jaCfWYKF8YS41XprBy80DqnSUb4TcJSmGgSlQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
 s=s31663417; t=1797771698; x=1798376498; i=deller@gmx.de;
 bh=ik3XmWZ6tBB+kXNz5RCU0aKEROOfPw8tQ/MbB14VSl0=;
 h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
 References:From:In-Reply-To:Content-Type:
 Content-Transfer-Encoding:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=Z9F9OsW1bAYrYGdQmIlxpnyjn+4DkEEhSBilR3P0yJq9DOf1IT0gDrYVOPNxcSyb
 CmC+NswbKYWsU5o3rqV4yMPygV6QGsWNyCIOaD1qtzu8wJZXyV613fGz5Zx4IIYGR
 PydM/nKP0S6oogxYyUsV2vNi1ZZ0fH0+vn8aq2ho7X4awu3i35pu1XVmTvutEbdGF
 me/xRuBhsm33/SKJlDaA2WowbtLvop7SVmOA7p6QHYtBq56yVScIwe5sxiuU1paNt
 bu7EkDs+Atut6JnTTEIpEsQG68EjFhHYqGJOAIy2nC94Rmsmiqd5v1hgNgkKu01yk
 wreABKNOZVatfHptqQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1N4zAs-1yLzl746j6-013mIj; Sun, 20
 Dec 2026 14:01:38 +0100
Message-ID: <53d658ea-a258-4b94-a771-09166c0d28b1@gmx.de>
Date: Sun, 20 Dec 2026 14:01:37 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/4] fbdev: pvr2fb: Parse boot options without copying them
To: Ilyas Mallah <github@ilyasm.dev>
Cc: linux-fbdev@vger.kernel.org, dri-devel@lists.freedesktop.org
References: <5a5711ab-4aed-474b-9e97-7b3fa1de2682@gmx.de>
 <20261220120737.10280-1-github@ilyasm.dev>
From: Helge Deller <deller@gmx.de>
Content-Language: en-US
Autocrypt: addr=deller@gmx.de; keydata=
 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
In-Reply-To: <20261220120737.10280-1-github@ilyasm.dev>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:eaSZN6QY1H/W1ErSJ4ZEB4DQg77NYPOKOK9SBC4RAeWURDAqXLf
 zlST4ARJvuwgctRmVe+lDCtNUR4wFa0vN9+xjlYK3AE+Sia3dhy9N7nLt/b3A+t1uf7CzJw
 tF+Zvvo0L9evCwGXW8Ry9f0jI8VaTv2cLA0zvyRJnEfRn6d+XWbDv4DRTxCBsx0tHub+QXD
 3KPxqHG5OCYmsG7/wG6wA==
UI-OutboundReport: notjunk:1;M01:P0:52N2swvuWzI=;0EAd9+ilpx+qho4mqTyioQwlWYY
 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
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
X-Spam-Status: No, score=-9.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/20/26 13:07, Ilyas Mallah wrote:
> Hi Helge,
>=20
> Thanks for the review.
>=20
> On 12/20/26 Helge Deller wrote:
>> @@ -1038,24 +1038,22 @@ static void pvr2fb_pci_exit(void)
>>   static int __init pvr2fb_setup(char *options)
>>   {
>> +	const char *cable_arg =3D "";
>> +	const char *output_arg =3D "";

I think this can become
const char *cable_arg =3D NULL;

if you change in the code later on:
	if (*cable_arg) ...
to
	if (cable_arg) ...

>>   	char *this_opt;
>> -	char cable_arg[80];
>> -	char output_arg[80];
>> [...]
>>   		} else if (!strncmp(this_opt, "cable:", 6)) {
>> -			strcpy(cable_arg, this_opt + 6);
>> +			cable_arg =3D this_opt + 6;
>>
>> why not strscpy() ?
>=20
> The copies aren't needed. Both arguments are only read in the two
> lookups at the end of pvr2fb_setup(), and this_opt points into the
> options string, which outlives them.
>=20
> Keeping the pointers removes the two stack buffers and the truncation
> case a fixed-size copy has.

Ok.
 =20
> If you prefer to keep the buffers, I'll send a v2 using strscpy().

No, but a v2 with the NULL change would be good.

Helge
