Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4876E606A31A
	for <dri-devel@archiver.kernel.org>; Mon, 21 Dec 2026 13:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=fireburn-co-uk.20260707.gappssmtp.com header.i=@fireburn-co-uk.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=CU1GaR/6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA22610E98C;
	Mon, 21 Dec 2026 13:43:37 +0000 (UTC)
Received: from mail-pf1-f177.google.com (mail-pf1-f177.google.com
 [209.85.210.177])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 31C8610E98C
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 13:43:31 +0000 (UTC)
Received: by mail-pf1-f177.google.com with SMTP id
 d2e1a72fcca58-8e62bd929acso2503526b3a.1
 for <dri-devel@lists.freedesktop.org>; Mon, 21 Dec 2026 05:43:31 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797860611; cv=none;
 d=google.com; s=arc-20260327;
 b=Qz6L6gwu9bxlbaRkHAq/Hgteg+G0f+xH9cvMzxwUiK6Ynrd9qDi/zJ+yYpkPNhumKM
 BxZqpRe0AyZ3kGYcUtOgodHuFvCS5gTTHJDAt5NRXhXa+cxuT6FGqb8ajn7nj0H4doIh
 nR/WZm9VOPcsTHBMrWIUNbUfkJqjsHpAASSlTJJQzQSz9cjFNBcG59/dPKvb1uk1tEHR
 wYMRUU4lqjIfTPA24SZxMM+RTQRThy3C3COnUJ7gkFZ6EtwA2BNHstRvpNvofBiQ5EZj
 U0p4k7278rmnpdtIhuG+dJcpDAeY7SkIG3yih47tLd3ntG5eWWtpth7Cyi8aC/m57IaT
 MA2g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
 fh=tu2oZ4KpjNXlxTq+4eM0jSVnUyMjrOq6LDU4WKmv+Xs=;
 b=Ax1De5WsPIY/pv5keADJI6hvR2hiRU6oe7laQQyAwNR+9VOHaTY0XvVj0MJod3dvqk
 CUkHpNW0wOH+YEsQVDX9G+Xaxb0r+JehNbdNg3hTFxSFOf7N1WJk5bhyZhUY8vmNGGvl
 Zi5B/BgZh0HVT6YcZTQ2qks474B7llTd2pL2FOXRM6v8GgniJA601LmPjs2WuY5UlYWM
 u+K4AkeEOS/VaQiu+WKQHq2AwKqhLMTbug5DsQh5ct9kxFKtadLIKAgVri20eZ+nlC2B
 V+sBd4LjsXRjkjSuf3Cw9w7k80gCDkT5emNUml+ZA0tewZZ8CQ1kn2SOpq65aMYx4Lm0
 o6HA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=fireburn-co-uk.20260707.gappssmtp.com; s=20260707; t=1797860611; x=1798465411;
 darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
 b=CU1GaR/6cLCnU/Az7TWuhhMAzB6YjKRa5ayCXoYat1wyesQ2yiWzeAoL611KCPQ0MI
 QDC5YX8q6U48fBEqudZ6tP8usD5HDg0QCc555+OBE7oZQ9tu+nZh66sc+PVrgZB95DRU
 z9U2iXrdR0c4BkVZ3v5MGlTllLhBObM/n3zZ12rXpxfr+0NMBjgsJtGglwKuzXAAygjZ
 rgQebcBjD/IEAq5/4uYywT9f3t3Y/M8li4TdWwajQIYaO3RGSaM1fmJ1bgxvYAF/uc39
 KivBsDtI3IIb5VNp+S5nU5rr+42/gyUUSW4XkuywUMEeZOEKHay8A2lo7BXrpMC1SVsH
 05ew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797860611; x=1798465411;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Nj/un18nOWXeQRj+FaV/wFrFNz8lxxDvf2xzlxE/FHE=;
 b=pG4FGqZwGbza0jD5bifK4VBLD8PCgwlshiME1RrvlLm3fIEUI1KlnDlWr/br2NIPoe
 jbxV+yyiGyQiMpxX3k0pCyeeUiqsPF16E3Ot/B766K3r7XNcVZRZ4M6WHbBR4n/SHltQ
 k2rHXO7GfOlTbVvj7noBaiit6BhHx8GibTCZoX+fGWkgEVxtJuop165gfMaSfgcxgB4H
 5Fsn3DFd553gLgOJ8RxcWHLZ1qbovnusxFITyqChuUHDfJ34nq6t/G1cqa9FYhUxeIM3
 59bZMh7Y3PRRaAt3PDxtNWzeilQkgT0DIT1cj4XFxqM/X5yFLoKd6mvb2z6s4/SybGeN
 tyLQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFBdbM9owd15n9s30gzY7DMAkNL6/fh4z0saCjB9NlQp1upSsWyZ5GVtI5kvi+wsGzocmwOqYasv+M=@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHSmV0ybgmpzF+xOWkxSTlSnfsDLqxSsOoj+ZoycrVJZPnWvQsw
 kWpUsPbfz5hYWOga2+7DNgHy7Ax2XMjYPOS0G/RZjQzjaplVKQDK7tvGi+yf/xSW5ImfVjRH3GH
 KdyjYMd6KY/MGoU2HUt0I1jHumXuTGBZjHgiCZcYv
X-Gm-Gg: AZFdTZcF922/nNmVxAte+3Z5FdGxAJh11IV8e4xgsyQQwrdsce09WQJ8Qi1jGSTb7rB
 9hk0Yam5AdfpVgEP83N1IbneNVbA1+0GhFfYP3fHzMv7CIOrqMD5hpw2rWC7u9noOG18LhA/FTP
 x+ZGADm55E7oltSFlR2Em2K39HKKKfzGxCxqLvc6EovbqkL04ZyJM9tlnthRmV4YvXdM9+lUIuj
 ILHd19zsO7d5pTXjO6yf11XTy55tt02po6Et2+twN7DXOmmSaSsaQYnLxijxkZK4B5v9wHxXDQC
 wU+xydTMQHmvdoozax8lnCAKAVlNNADxZq7VzRin0bNoAzu3bunsZRyI3vd5PT0n8bsyTNFOSn/
 0Bq5eGe+VnZJp+yKPJY8sR+izXOnUVLG7fvTYV3sPunfdi5GnhnjBuHAcFeUZD4BEbOZRiUcVOv
 +MJyTLb8Jh0NbntC4HyUoEOkJbW96fGR30/FiF9LftrO9GSwpk
X-Received: by 2002:a17:90b:4c8e:b0:3b9:ba40:2815 with SMTP id
 98e67ed59e1d1-3b9ba402881mr5551624a91.53.1797860609967; Mon, 21 Dec 2026
 05:43:29 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <bab6715232584f339b9bebc635bc139f@jakemp.com>
 <4f52a2b91dce45d7854230807cc67ed2@jakemp.com>
 <CAHbf0-E5pRA0b_ryB8rHAdMO7oFbQ2NLcd=fpMJisK1Cy39iJg@mail.gmail.com>
 <d342a123950f4510bb06c583678066ea@jakemp.com>
 <CAHbf0-HH+r47O_FY2-5+pGn4y+SCM=B0xnqEUEK4-+YZ4eMb8Q@mail.gmail.com>
In-Reply-To: <CAHbf0-HH+r47O_FY2-5+pGn4y+SCM=B0xnqEUEK4-+YZ4eMb8Q@mail.gmail.com>
From: Mike Lothian <mike@fireburn.co.uk>
Date: Mon, 21 Dec 2026 13:43:18 +0000
X-Gm-Features: Aa3M54qeMZfnCG45XCmEOfvnxLDq1qufAscog_bS_du99snBCtrK5TEWirL7k0Y
Message-ID: <CAHbf0-F=v3P5XdutjGynovMSYd569idfAqLSnyoz==ADW+BZ-Q@mail.gmail.com>
Subject: Re: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490692]
To: Andrew.Bateman@synaptics.com, rahul.patel@synaptics.com, 
 eric.stauffer@synaptics.com, neeta.shenoy@synaptics.com, 
 munjal.shah@synaptics.com
Cc: Michal.Lukaszek@synaptics.com, yiming.shen@synaptics.com, 
 chiaki.ishii@jp.synaptics.com, ipdocs@synaptics.com, cso@jakemp.com, 
 JLeeming@jakemp.com, hassane.el-khoury@onsemi.com, Krystal.Heaton@onsemi.com, 
 investor@onsemi.com, jzb@lwn.net, gregkh@linuxfoundation.org, 
 airlied@gmail.com, emeintzer@openinventionnetwork.com, 
 kbergelt@openinventionnetwork.com, rgostanian@openinventionnetwork.com, 
 raffi@openinventionnetwork.com, rebeccarumbul@rustfoundation.org, 
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi all

I'm disappointed to have heard nothing in response to my email of 4
December. The deadline of Friday 18 December has now passed

I've noted that the IPO register shows DisplayLink (UK) Limited's
address for service on both GB2484736 and GB2485613 was changed to J A
Kemp LLP on 17 December, notified on 11 December

As I said I would, I've filed requests today with the UK Intellectual
Property Office for opinions under section 74A of the Patents Act 1977
on the validity of both patents, on novelty and inventive step

The offer in my last email still stands. A written commitment not to
pursue Vino, or the people who develop and use it, under these two
patents would let me withdraw both requests and get back to improving
the driver

I'll publish the redacted filings at https://vino.fireburn.co.uk

Cheers

Mike


On Fri, 4 Dec 2026 at 18:38, Mike Lothian <mike@fireburn.co.uk> wrote:
>
> Hi Synaptics
>
> I'm writing to ask you to reconsider your position on Vino before I start=
 challenging your patents
>
> You've made it clear you won't license GB2484736 and GB2485613, the two p=
atents you say Vino infringes. I don't believe either of them are valid, an=
d I'm preparing to challenge both at the UK Intellectual Property Office
>
> Before I do that, I'm giving you one final chance to let Vino go ahead in=
 full
>
> In my opinion Vino adds value to your products. It lets people use the Di=
splayLink docks they've already bought on Linux, natively, without an out-o=
f-tree driver. That sells your hardware, it doesn't compete with it
>
> It doesn't give your competitors anything they couldn't get for themselve=
s. Anyone with a dock and a USB analyser could do what I've done, and Vino =
only talks to your hardware
>
> It would also stop the damage being done to your reputation in the open-s=
ource world, which judging by the coverage on LWN and Phoronix, and their c=
omments, it's already been considerable
>
> Please think about what's at stake. If the two patents are revoked, they'=
re gone for everyone, not just for me. In my view that alone would "eviscer=
ate" the competitive edge they're meant to protect. Letting a hobbyist's op=
en-source driver go ahead costs you far less
>
> As for your demands for $25,000, rising by $25,000 every week, I don't be=
lieve they would be legal or enforceable here in the UK. But I'd much rathe=
r get back to improving Vino than spend my time on a court case, and I expe=
ct you'd rather not have one either
>
> With onsemi's acquisition due to complete next year, this seems like a go=
od moment to reset your relationship with the Linux community
>
> All I'm asking for is a written commitment that Synaptics won't pursue Vi=
no, or the people who develop and use it, under these two patents, for exam=
ple a royalty-free licence or a covenant not to sue
>
> If I haven't heard from you by Friday 18 December, I'll go ahead with the=
 challenge
>
> The story so far is at https://vino.fireburn.co.uk. The code is back up a=
t https://github.com/FireBurn/Vino, with a full kernel tree on the vino bra=
nch at https://github.com/FireBurn/linux/tree/vino. Most of the driver is t=
here. The only parts I've held back are the bits you've taken issue with
>
> Cheers
>
> Mike
>
> On Wed, Oct 14, 2026 03:58 PM, Clive So <cso@jakemp.com> wrote:
>>
>> Dear Mr Lothian
>>
>> Thank you for your prompt reply.
>>
>> Yours sincerely
>>
>> Clive So
>>
>>
>> Clive So
>> Partner, European and UK Patent Attorney
>> UPC Representative
>> For J A Kemp LLP
>>
>> DD:+44 20 3077 8659
>> T: +44 20 3077 8600
>> E: cso@jakemp.com
>> W: jakemp.com
>>
>> J A Kemp LLP
>> 80 Turnmill Street
>> London
>> EC1M 5QU
>>
>>
>>
>> -----Original Message-----
>> From: Mike Lothian <mike@fireburn.co.uk>
>> Sent: 14 October 2026 12:20
>> To: Clive So <cso@jakemp.com>
>> Cc: chiaki.ishii@jp.synaptics.com; ipdocs@synaptics.com; yiming.shen@syn=
aptics.com; Andrew.Bateman@synaptics.com; John Leeming <JLeeming@jakemp.com=
>; dri-devel@lists.freedesktop.org; gregkh@linuxfoundation.org; emeintzer@o=
peninventionnetwork.com; kbergelt@openinventionnetwork.com; rgostanian@open=
inventionnetwork.com; raffi@openinventionnetwork.com; airlied@gmail.com; Li=
nux Kernel Mailing List <linux-kernel@vger.kernel.org>
>> Subject: RE: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID74=
90692]
>>
>> Dear Mr So
>>
>> Vino Driver - Your Ref: K41139GB JGL/CKS
>>
>> I acknowledge receipt of your letter of 14 October 2026 and the copies
>> of GB2484736 and GB2485613.
>>
>> I am an individual hobbyist developer and I am not legally
>> represented. I set out my position briefly below. I do not accept that
>> any act of mine infringes either patent, and all my rights are
>> reserved
>>
>> 1. Domicile
>>
>> I am domiciled in Scotland, not England and Wales. Under Schedule 4 to
>> the Civil Jurisdiction and Judgments Act 1982, a person domiciled in
>> Scotland is to be sued in Scotland. I would therefore expect any
>> proceedings your client may contemplate against me to be brought in
>> the Court of Session, and I would contest any attempt to bring them
>> elsewhere
>>
>> 2. Validity
>>
>> Your letter states that it is irrelevant whether the inventions are
>> "easy" or familiar so long as the patents remain in force. I do not
>> agree. Invalidity is a complete defence to an infringement claim
>> (section 74(1)(a) of the Patents Act 1977), and any claim would be met
>> with a counterclaim for revocation under section 72
>>
>> The UK IPO's own Section 17 search reports are instructive:
>>
>> - GB1017882.0 (GB2484736), search dated 22 February 2011: seven
>> documents (EP1975916, US2009/074052, EP0653727, WO99/57908,
>> JP2002135593, US7197190 and US2008/049041) were each cited as category
>> X against claims 1-4 and 6-9 as filed.
>>
>> - GB1019766.3 (GB2485613), search dated 22 March 2011: six documents
>> (EP0847203, US2006/0130103, WO98/26606, EP0782345, US2008/0298463 and
>> US6088395) were each cited as category X against every claim as filed,
>> claims 1-10.
>>
>> In both cases the independent claims as filed contained no network or
>> transport limitation. The claims were granted only after being amended
>> to add delivery of the display data over a "general-purpose data
>> network" (and, for GB2485613, a "transport protocol" with an
>> "unpackaging" step). That added feature was not new. The patents' own
>> description admits that connecting an additional display to a computer
>> over USB was already common practice. It was also disclosed well
>> before the 2010 filing dates, for example in the RFB/VNC protocol
>> specification (January 1998), which delivers position-tagged
>> rectangular framebuffer updates over "any reliable transport". Prior
>> art not considered during prosecution also discloses the
>> compressed-frame-buffer and Haar-coded tile features, including
>> US5835082 (priority 1994) and US6272180 (priority 1997). I have a
>> fuller analysis and will rely on it if necessary
>>
>> I would add that the methods claimed are performed by the display
>> control device itself, i.e. your client's own DisplayLink hardware,
>> purchased lawfully by its users
>>
>> 3. Open Invention Network
>>
>> Synaptics Incorporated is an OIN licensee, and I am also an OIN
>> licensee (since 17/08/2026). I understand your client takes the
>> position that the OIN licence does not extend to the DisplayLink
>> patents. The OIN licence defines "Affiliate" as any person that "now
>> or in the future" is a Subsidiary of the licensee, and "Your Patents"
>> as patents under which the licensee "or any of Your Affiliates" has at
>> any time during the Capture Period the right to grant licences.
>> DisplayLink became part of Synaptics in July 2020. Please identify the
>> specific provision, or any Limitation Election made by your client
>> (with its date), on which your client relies to exclude these patents
>>
>> Finally, I note your letter makes no specific request of me other than
>> acknowledgment of receipt. If your client has a specific proposal, I
>> remain open to discussing a sensible resolution, as I have said to
>> your client previously
>>
>> Yours sincerely
>>
>> Mike Lothian
>>
>>
>> On Wed, 14 Oct 2026 at 11:22, Clive So <cso@jakemp.com> wrote:
>> >
>> > Dear Mr Lothian
>> >
>> >
>> >
>> > Copies of the two patents mentioned in my letter below were missing =
=E2=80=93 these are now attached.
>> >
>> >
>> >
>> > Yours sincerely
>> >
>> >
>> >
>> > Clive So
>> >
>> >
>> >
>> > Clive So
>> > Partner, European and UK Patent Attorney
>> > UPC Representative
>> > For J A Kemp LLP
>> >
>> >
>> >
>> > DD: +44 20 3077 8659
>> > T: +44 20 3077 8600
>> > E: cso@jakemp.com
>> > W:jakemp.com J A Kemp LLP
>> > 80 Turnmill Street
>> > London
>> > EC1M 5QU
>> >
>> >
>> >
>> >
>> > From: Clive So
>> > Sent: 14 October 2026 11:16
>> > To: 'mike@fireburn.co.uk' <mike@fireburn.co.uk>
>> > Cc: 'chiaki.ishii@jp.synaptics.com' <chiaki.ishii@jp.synaptics.com>; '=
ipdocs@synaptics.com' <ipdocs@synaptics.com>; 'yiming.shen@synaptics.com' <=
yiming.shen@synaptics.com>; 'Andrew.Bateman@synaptics.com' <Andrew.Bateman@=
synaptics.com>; John Leeming <jleeming@jakemp.com>
>> > Subject: Vino Driver - J A Kemp Ref: K41139GB JGL/CKS [JAK-DMS.FID7490=
692]
>> >
>> >
>> >
>> > Dear Mr Lothian
>> >
>> >
>> >
>> > Vino Driver
>> >
>> > Our Ref: K41139GB JGL/CKS
>> >
>> > Please find attached our letter concerning your Vino Driver project.
>> >
>> >
>> >
>> > Kindly acknowledge receipt.
>> >
>> >
>> > Yours sincerely
>> >
>> >
>> >
>> > Clive So
>> >
>> > J A Kemp LLP is a Limited Liability Partnership, registered in England=
 and Wales (registered number OC427581) and regulated by IPReg. Our registe=
red office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the wo=
rd =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email=
 and any earlier email in this chain, including any attachments, are confid=
ential and may be subject to legal professional privilege. We do not author=
ise reading, copying or use by anyone other than the intended recipient. If=
 you have received any emails from J A Kemp in error, please do not copy or=
 disclose them but email us immediately at mail@jakemp.com or telephone us =
on + 44 20 3077 8600.
>> >
>> >
>> J A Kemp LLP is a Limited Liability Partnership, registered in England a=
nd Wales (registered number OC427581) and regulated by IPReg. Our registere=
d office is at 80 Turnmill Street, London EC1M 5QU, UK. Our use of the word=
 =E2=80=98partner=E2=80=99 refers to a member of J A Kemp LLP. This email a=
nd any earlier email in this chain, including any attachments, are confiden=
tial and may be subject to legal professional privilege. We do not authoris=
e reading, copying or use by anyone other than the intended recipient. If y=
ou have received any emails from J A Kemp in error, please do not copy or d=
isclose them but email us immediately at mail@jakemp.com or telephone us on=
 + 44 20 3077 8600.
>>
>>
